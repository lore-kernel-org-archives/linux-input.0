Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008774;
	b=fwnZBazz8CgE2KFOHDKrVf+YEweHqSKANbnDxpSAyt30Z8ppca6tq9ed8ag9GKv3VHql
	 CSQO4/xCDiZ3QFAd8STR6tQKW9Dq3+RzgXKjZm5tzBRse13Id1PcvBeDFadT3hcmzwiOa
	 d7mITwgta4jX0jH+38TIJfn5te5OJyoWooyZuBUZvK1OQdOdhbwk0VSUt+xcrr4btVHbd
	 /Kjg1WC0liH5rPgdxHh0Mi0CYRmb/wn8AvBZGMMn1w2ar7qamc3C55cwHLrbHgrWSFJ8G
	 Gbw2QBuiwZqwJNSdbwBbv6N/+SIJVY474FWQBkX4IjDvioHiWgLrDZlholxBoQZpslg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JcQUmNj0EiOxlmgDGOia0h66QHPkv8+RD1ObCgYmHsc=;
	b=XOe0n+hu7OppUkDj9iP3xpbPBVXisl/KqtVAO5bnTX2oc9NyqGzU0D66EV4jdZqHEaKP
	 UOxzKdJdYbx+Ghq8Pqt66s+FBM50x/Hn2aI8FR3qAscm15taiWuIW5J2+mErWPOoBkhA/
	 TENlBjMWi4PBCv6KCqyMDR0xOnh0FKfm3UtnfuOMzJlHt47jNjEvrOLSMRz60ArxbN57m
	 yHLThZHQ/iZFT1BKkmJ0uAfAGWc7vB+UM4u2whd/G5SoaAgRIAeH0oLwc4vdfxFrUtImT
	 eGJXKmHvqcxZKVab5MppwmuykCMCBkfVg4Ji7ZoQ/ZUtMAT7YImmZA4wQly+N4wGgIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enON5tkI;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD970606A325
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 03:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD970606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enON5tkI
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-18818daa3e7so4831404c88.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 19:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008773; x=1796613573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JcQUmNj0EiOxlmgDGOia0h66QHPkv8+RD1ObCgYmHsc=;
        b=enON5tkIU3ltKEjZfUrx5Uzoa/x69+lhs3GoM+vyTHRx241diZs4wIiPyt+HA5hOmG
         IpVAryunljeaTxNH32AsPNXAsKbH9lBk90V5gQIp/+NiyTsnUXPS69wyw4NsWKngevp7
         FNWr1SPA9aEFHeZNcmhnpd/G3MMNbDRV+xrioV5zSMoBkoxche/Pr0sT0uX7XOr3oX0i
         7b/sCyODVxDptRg+/kcoTnvK1trhN+280DZnsFC57MohC9vhqQOb/WBhRzCH1Zzt4UyI
         x0mh3dSjRjLRvw99bvj4gHP12uFdHf4cByeWx2rqlZuv291yZubj7kd8bsgkt4yh1MCW
         Jz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008773; x=1796613573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JcQUmNj0EiOxlmgDGOia0h66QHPkv8+RD1ObCgYmHsc=;
        b=L0uYWza1kv8oLXkYEFOrgzVNma20aJ4X35PQXnXm/tO5ytYpYBxGO3LdPQySK3ldiv
         QwFT/kr8+QRIzKwn+CGS2KZDKIlYe9/DncnU1ITS5ZJTcHgmB1yzhYNbx/mZc4+2GVlO
         DPu7/ZzTlsc5Aw+JgTs13h68NgudqH7eCXXRE2dAchaohojkLRdpW6pulxRn/YBdprd3
         B23PM8AO3PPuiHDQ42jvtFVr5+itSNRU3q1JcF2uylZ/RPark9LdNjFEZQlmPz6nIzEs
         UV9XijIBMgFHawI6izTGvohplgRLm0V43c1PHqRiR2bcrfAF9gSDSE9AKhBUyJ+2y3Ym
         zTIQ==
X-Forwarded-Encrypted: i=1; AL+hErHb8mje51JRZ8H26OM4XSmJdy7d5axtuYK40DSiLxydQWf+JAGfJOXFNPY85b+1+5QEYZegA2kc2iDBxA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ek5piTvwB5Zev3WtuF+JVBtUZ3sE4XdrweZ1H38OW/ufJmcpk
	Ii9+bFCUGbSEUk/xnaxn4woCnnt+p5JPXNajCMl0Ib/lCp81M0NRMxxA
X-Gm-Gg: AZFdTZcp9CWBdgbqh6wR1380kEOchfihXwjcTEdHr8nXguLfBTy/o0H5AQ6PO1dsW6U
	gxdd2wiJ9loyN8lgzr1gW41i83iOTLYNrE23xyi2EEaU6e5GSOrn/Xd2hlL8UD8kPl0m1qsw+eC
	Zu0MjVIEoV/49e6sDkXoN6lxs5WQ5ujPiyhuv5KUVf/XSPw90vIwelVR7G4Ujyw3ShTY3XuWKeF
	5u6gX28PdkAqPI4R+WzqtyL98VsOS6bEvFCyrMnLct22w4zSo8Reza8bQYxibNNJcP/VDMmYRKn
	1fY5ngNq0yDqTn17i1qryEraiZ+sWCtuaC/sJyCt0hBjfFzg8GB224YCp7gHs4MgR8+oJtSmumE
	NK7Jiefw0+RxSyjjMLXG3Ro0+swlthlW1f91WnigdjTl+Wla2GwBirmjkK1A0he3gRBAo/6pPSP
	bLEwx0+F6q1qNdJNV8346BnHpoSLGi9mWR8H2zAhSgX4gLKMBmulLGo3Mgtrq/stdtP0Lvln6f3
	aSIMUYvdYfpxDkPO5fCxN1GkiHg0DP+v6kBdvQ7U82nSPMg8+JahaZfAVBLWj2mIhiv0NFjzu+7
	oYtssUnipSDWzGc9TyygKBll81EE1ic6cMQX/SY2+oLQarLfvWQ5qDm5oN+IQFTV4RU2LgnniMJ
	6KLr8yQ/FlA7eHlrLCtdAuqSfFhxSXtPCLNBHZtzdWGYPlf7wwwuwcIFzU5dbWOLg4pYwkTKnil
	kQRQ==
X-Received: by 2002:a05:7022:f90b:b0:1b2:6d4d:9d8a with SMTP id a92af1059eb24-1b56f36d5fbmr21901714c88.2.1796008772676;
        Sun, 29 Nov 2026 19:19:32 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.232])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm89679439c88.5.2026.11.29.19.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:19:32 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Dudley Du <dudl@cypress.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gui-Dong Han <hanguidong02@gmail.com>,
	baijiaju1990@gmail.com
Subject: [PATCH] Input: cyapa - publish PIP command state to the IRQ handler
Date: Mon, 30 Nov 2026 11:19:27 +0800
Message-Id: <20261130031927.557229-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cyapa_i2c_pip_cmd_irq_sync() sets is_irq_mode and the response parameters
before cyapa_do_i2c_pip_cmd_irq_sync() or cyapa_do_i2c_pip_cmd_polling()
increments cmd_issued. cyapa_pip_irq_cmd_handler() reads cmd_issued
without holding cmd_lock to decide whether to inspect that state.

However, atomic_inc() and atomic_read() are unordered. On weakly ordered
architectures, cyapa_pip_irq_cmd_handler() can observe a nonzero
cmd_issued before the updates to is_irq_mode or the response parameters
become visible, causing it to misread the command mode or use stale
response state.

Add smp_wmb() before atomic_inc(&pip->cmd_issued) in both command paths,
and use atomic_read_acquire(&pip->cmd_issued) in
cyapa_pip_irq_cmd_handler() to ensure the setup stores are visible once a
nonzero count is observed.

Fixes: 6972a859601a ("Input: cyapa - add gen5 trackpad device basic functions support")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
Found by auditing atomic operations used for synchronization.
A similar fix can be found in 6df8e84aa6b5.
---
 drivers/input/mouse/cyapa_gen5.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/mouse/cyapa_gen5.c b/drivers/input/mouse/cyapa_gen5.c
index 59f6e97d5482..8f5cec948878 100644
--- a/drivers/input/mouse/cyapa_gen5.c
+++ b/drivers/input/mouse/cyapa_gen5.c
@@ -544,6 +544,8 @@ static int cyapa_do_i2c_pip_cmd_irq_sync(
 	/* Wait for interrupt to set ready completion */
 	init_completion(&pip->cmd_ready);
 
+	/* Publish command state to cyapa_pip_irq_cmd_handler(). */
+	smp_wmb();
 	atomic_inc(&pip->cmd_issued);
 	error = cyapa_i2c_pip_write(cyapa, cmd, cmd_len);
 	if (error) {
@@ -574,6 +576,8 @@ static int cyapa_do_i2c_pip_cmd_polling(
 	int length;
 	int error;
 
+	/* Publish command state to cyapa_pip_irq_cmd_handler(). */
+	smp_wmb();
 	atomic_inc(&pip->cmd_issued);
 	error = cyapa_i2c_pip_write(cyapa, cmd, cmd_len);
 	if (error) {
@@ -2608,7 +2612,7 @@ bool cyapa_pip_irq_cmd_handler(struct cyapa *cyapa)
 	struct cyapa_pip_cmd_states *pip = &cyapa->cmd_states.pip;
 	int length;
 
-	if (atomic_read(&pip->cmd_issued)) {
+	if (atomic_read_acquire(&pip->cmd_issued)) {
 		/* Polling command response data. */
 		if (pip->is_irq_mode == false)
 			return false;

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.34.1

