<?php require 'config.php'; ?>
<ul>
<?php foreach (db()->query('SELECT nome, emoji FROM linguagens ORDER BY nome') as $l): ?>
  <li><?= htmlspecialchars($l['emoji'] . ' ' . $l['nome'], ENT_QUOTES, 'UTF-8') ?></li>
<?php endforeach; ?>
</ul>