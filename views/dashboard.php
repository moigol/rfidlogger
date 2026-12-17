<div class="container">
    <main>
        <section class="filters">
            <div class="filter-group">
                <label for="date-from">Date From:</label>
                <input type="date" id="date-from">
            </div>
            <div class="filter-group">
                <label for="date-to">Date To:</label>
                <input type="date" id="date-to">
            </div>
            <div class="filter-group">
                <label for="scanner-filter">Scanner:</label>
                <select id="scanner-filter">
                    <option value="">All Scanners</option>
                </select>
            </div>
            <div class="filter-group">
                <label for="tag-filter">RFID Tag:</label>
                <select id="tag-filter">
                    <option value="">All Tags</option>
                </select>
            </div>
            <div class="filter-group">
                <label for="item-filter">Item (Tag ID):</label>
                <select id="item-filter">
                    <option value="">All Items</option>
                </select>
            </div>
            <div class="filter-group">
                <label for="type-filter">Type:</label>
                <select id="type-filter">
                    <option value="">All Types</option>
                    <option value="IN">IN</option>
                    <option value="OUT">OUT</option>
                </select>
            </div>
            
            <button id="apply-filters">Apply Filters</button>
            <button id="reset-filters" style="background-color: #95a5a6;">Reset Filters</button>
        </section>

        <section class="logs">
            <h2>Recent Logs</h2>
            <div class="table-container">
                <table id="logs-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Type</th>
                            <th>Location</th>
                            <th>Tag ID</th>
                            <th>Item Name</th>
                            <th>Date & Time</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Logs will be populated here -->
                    </tbody>
                </table>
            </div>
            <div class="pagination">
                <button id="prev-page" disabled>Previous</button>
                <span id="page-info">Page 1 of 1</span>
                <button id="next-page" disabled>Next</button>
            </div>
        </section>
    </main>
</div>

<script src="assets/js/dashboard.js"></script>