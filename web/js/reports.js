const stages = {
    approved: { next: "reviewed", label: "Mark as reviewed" },
    reviewed: { next: "resolved", label: "Mark as resolved" },
    resolved: { next: null, label: null }
};

// expand / collapse
document.querySelectorAll(".report-head").forEach(function (head) {
    head.addEventListener("click", function () {
        head.parentElement.classList.toggle("open");
    });
});

// change status
document.querySelectorAll(".status-btn").forEach(function (button) {
    button.addEventListener("click", function () {
        const id = button.dataset.id;
        const stage = button.dataset.stage;

        button.disabled = true;

        fetch("../updateStatus", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: new URLSearchParams({ id: id, stage: stage })
        })
        .then(function (response) {
            if (response.status === 401) {
                window.location.href = "login.jsp";
                return null;
            }
            if (!response.ok) {
                throw new Error("status " + response.status);
            }
            return response.text();
        })
        .then(function (date) {
            if (date === null) {
                return;
            }
            document.getElementById("status-" + id).textContent = stage;
            document.getElementById(stage + "-" + id).textContent = date.substring(0, 16);

            const info = stages[stage];
            if (info.next) {
                button.dataset.stage = info.next;
                button.textContent = info.label;
                button.disabled = false;
            } else {
                button.remove();
            }
        })
        .catch(function () {
            button.disabled = false;
            alert("Could not change the status, try again.");
        });
    });
});

// delete
document.querySelectorAll(".delete-btn").forEach(function (button) {
    button.addEventListener("click", function () {
        const id = button.dataset.id;

        if (!confirm("Delete this report? This cannot be undone.")) {
            return;
        }

        button.disabled = true;

        fetch("../deleteReport", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: new URLSearchParams({ id: id })
        })
        .then(function (response) {
            if (response.status === 401) {
                window.location.href = "login.jsp";
                return;
            }
            if (!response.ok) {
                throw new Error("status " + response.status);
            }
            document.getElementById("report-" + id).remove();

            if (document.querySelectorAll(".report").length === 0) {
                const empty = document.createElement("p");
                empty.className = "empty";
                empty.textContent = "No reports yet.";
                document.querySelector("main").appendChild(empty);
            }
        })
        .catch(function () {
            button.disabled = false;
            alert("Could not delete the report, try again.");
        });
    });
});