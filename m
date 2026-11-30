Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003721;
	b=mR25RujiC7nTWtK65JV5lZrhwAsJImF40zXKAEryjPxv8e0mse1z3EFwjDzLrRiZ5LJJ
	 kwoAwpmaoSFuiZapBy+UnqrQakWvkfEBpzjIxDZvgdbHI3yy5AbGdcdPE0m9ZzpSGubjZ
	 D/9kIhmBZN0ieadcLPKvucIseiYvXTVnYivEvghzuNtP4UUcFGVBgYdWJgpwUZ1W8iepM
	 qRYq4082RrNJkU5od+hnkKRz/OHWnSTeyH3bpuT13S8QEoExCTtdhI9xniVkNPMI3xAJm
	 TRm/1Iyk6cqar2BKYJVkGUskggOTvbTDmWNonrVlhoQULwbBlSn5nbrlodJsXpeXsAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rj+2I3EzYynBABljjb7z81f2G/51UZnv9zHy1StyJCg=;
	b=af04AzAB1tJu5LMqWbuQZbBxaQfWxDE2QRzaaQ4hbXjrBwkviOtfUZeaytnnFrXvgQY6
	 fMxGyXe7nie00y/L+AlGGbCx3OhRmfUWi32xUZxVJKXQiqiLJwpYBae1JVYtSP/j7YAe7
	 7p7AojZzXy/Km29Cix20lvkyrTETLmJlAFpr92fq3LDKE+9z4hXYslPBSsrZInBgAKEFu
	 PJa0WbBwkq+uwb0h5/sz1NE0pF2jq0BSCSas6nFwEoOHQe+qI4tnbp1itNvEyqiuD3X2Z
	 8htVxxAOcTfmo5lwLepUNKnCxWwP7gkuAz+EFrMaeH8bm+tsdWL1h+A91ZxxFUgH+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfkTsCeV;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05BC2606A687
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 01:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05BC2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfkTsCeV
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so408058a91.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 17:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796003720; x=1796608520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rj+2I3EzYynBABljjb7z81f2G/51UZnv9zHy1StyJCg=;
        b=dfkTsCeVXtK23t84GrqwuTmh9lAxVroft70MnKTqyhpuQyrZc95DgpNub+PueaKTBS
         NBVFh9l1ApwXBuOSSwTStgQwbi1SAAgWJIM//5sOIKCUp0jKLuGPEPGfbIhq/mrgUrm+
         SSLQabPcI7HqqTyWRGp/0VDsMv5yQYo2ZgJyutBB1CkDfiz8yYv2UO7BGlFCEOeDn0ig
         BI4pykQJOmmg9rQI/U4tkasY3wpmys25kritPLvVJd73jHi73rcvD96tG1ux5rKV0Ilb
         y3ldbm23eXIKvhYWzF5XwzZ860pSz/AcBZEuBAzAjy6gadccaubV0LqMNibHSCnU9+02
         N4PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003720; x=1796608520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rj+2I3EzYynBABljjb7z81f2G/51UZnv9zHy1StyJCg=;
        b=iZClPhj5HJXBEc7+lQ/CYnCGzO4MD8DwBwaISRUi0ucD9e5IH0rBQLwSNQz7XPwxhL
         G1OZRVEJWzneO9vG+oHzVppZtTFVFrnReJO9aEv5xoBcprISHkiqjjNDcrykVtgGp2JO
         r7wh5jkBz5ZrV2QcJckA0bIp84S1Cs68AnRdyshC+ZMZMkxtvGVqgu24r4j+I+XW81oH
         GeFJxio4Qg3Akimord9p9KV4HAFqa04EXXkY+CwC/Ug8bRQMHQDQaItj61nJgMMUjCqF
         4NaRz7kXP69hQ1xWudBWEKixO5c4VK6NS37BY2QQU3YT2zF5qzcTgl3ZBSRvNnCyZYkQ
         cLpw==
X-Forwarded-Encrypted: i=1; AL+hErFROy3rkgnOr4cGqjEtmJA6MEWhDvlGwfr+tGjgC05gQcOTrkyPTlE0T6ISom+l7J1qNmyvoWXQIlJDHg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ct958+DOLUgro7TxW7CWwhuPxy6ZAZNcySNq9nQUtJs+zp0AO
	LfrwN/Y1VxmvqpB2/akHnnHVya5Busr0GEW5Ab96g9/ALlHiIkjbEcof
X-Gm-Gg: AZFdTZcHf46FOyVjT6+q4oKlbReuXubeoFcGdcndw4SaGl88p7KqyQqkejy7NENDNig
	hI6mW5OGgefz9h/Gyw3i7S/Z0FqHvQXHp/8JKhQx4DBvM53vDQhtYKGkOsKYsKuwO7AcRZDbXWw
	IMZcg9yBNj4KbNboptdTU7EkvW8qOL8G11GXtijIgxgnnoCXQApkfc/U4rh9Jg9OytrQTLzsMzw
	AXwrD1ML9zaahSN0NRv+nVBow7plcdAyBNz2YkInpJqWRvgAvJ93MahMpGhnlQSHkvjs5+R/AY5
	c/34Hc3nTDp1brepsDNtrXYJ0Q1ykBJmVWJ8HbMUOU9KxFwVuQrM2kZ2B8UpGwlPwmX30FkiII0
	gwQE41DrE6eMPxMODh/ZidveqDXol9jrH7uvODWdftryRVhouVXQB/kNxYagh/sr+Ja5YNZpOuw
	DsljYmn9b71dvtXa4krpRrEs1Sjdf4thBiwIl+UxpPuTAFb0AlvuWIQiITuWHw/IC7jof+Btc9a
	PH8S5xOdeYEWHT4j0RdMsxslOrbQJvvkc5yC3ye5uzQA++NHQVKA8zuEIkVT8rfO4ru6DYVAJwh
	t/wi2oDTZlL1QWVS0zYxz4eHXaPHjzT27kwLv6LSNlB26GBThUJHXLl2HGHpS4J+RIqhbrwK0Qi
	zmDPAF6BHKtuSftSUASusx+9ZqRYvYxRR+Xt4ynJCoiVWhg04hg==
X-Received: by 2002:a17:90b:3d4d:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b41c95b149mr31549700a91.40.1796003720292;
        Sun, 29 Nov 2026 17:55:20 -0800 (PST)
Received: from sscapacity ([115.145.173.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm53085732a91.10.2026.11.29.17.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:55:16 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-input@vger.kernel.org,
	Jinmo Yang <jinmo44.yang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] HID: wacom: fix use-after-free of battery power supply from input path
Date: Mon, 30 Nov 2026 01:54:55 +0000
Message-ID: <20261130015457.2127701-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.53.0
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

__wacom_notify_battery() runs from the HID input report path and calls
power_supply_changed() on wacom_battery->battery without any locking.
wacom_destroy_battery() releases that supply with devres_release_group()
from wacom_battery_work(), wacom_aes_battery_handler() and
wacom_wireless_work(), and only then clears ->battery.  An input report
that arrives during the release makes power_supply_changed() touch freed
memory.

With CONFIG_DEBUG_OBJECTS_WORK=y on v7.4-rc5, the supply is freed with
its ->changed_work still queued:

[   22.884165] ODEBUG: free active (active state 0) object: (____ptrval____) object type: work_struct hint: power_supply_changed_work+0x0/0x290
[   22.885513] WARNING: lib/debugobjects.c:629 at debug_print_object+0x1a4/0x3b0, CPU#1: kworker/1:1/40
[   22.889350] CPU: 1 UID: 0 PID: 40 Comm: kworker/1:1 Not tainted 7.4.0-rc5 #20 PREEMPT
[   22.890096] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
[   22.891060] Workqueue: events wacom_battery_work
[   22.898926] Call Trace:
[   22.899671]  debug_check_no_obj_freed+0x496/0x5f0
[   22.902563]  kfree+0x2a8/0x5b0
[   22.903327]  device_release+0xd7/0x280
[   22.904590]  kobject_put+0x1b8/0x340
[   22.904971]  device_unregister+0x2c/0x40
[   22.905334]  release_nodes+0xbc/0x380
[   22.906171]  devres_release_group+0x1c7/0x2d0
[   22.907351]  wacom_battery_work+0xec/0x180
[   22.907714]  process_one_work+0xa81/0x1ac0
[   22.910051]  worker_thread+0x728/0x1060
[   22.910994]  kthread+0x3ac/0x4a0
[   22.911295]  ret_from_fork+0x7a9/0x9b0
[   22.913392]  ret_from_fork_asm+0x1a/0x30

Protect ->battery with a per-battery spinlock: the input path holds it
across power_supply_changed(), and teardown takes and clears the pointer
under it before releasing the supply.

Clearing ->battery first lets wacom_battery_work() open a new devres
group while another worker is still releasing the old one.  Both groups
are keyed by &battery->bat_desc and find_group() returns the newest, so
if the new group is opened before the teardown looks it up, the teardown
releases the new group and the creator's devres_close_group() hits the
BUG_ON() in add_dr() on the old, already closed group.  Serialize
creation against teardown with a dedicated mutex.  wacom->lock cannot be
used: power_supply_unregister() waits for the brightness work of any LED
bound to the supply's triggers, and wacom_led_brightness_set() takes
wacom->lock.

Do the same for the remote batteries.

Fixes: fce9957d8f61 ("HID: wacom: Allow dynamic battery creation/destruction")
Cc: stable@vger.kernel.org
Co-developed-by: Jinmo Yang <jinmo44.yang@gmail.com>
Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/hid/wacom.h     |  2 ++
 drivers/hid/wacom_sys.c | 47 +++++++++++++++++++++++++++++++++++------
 drivers/hid/wacom_wac.c |  3 +++
 3 files changed, 46 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/wacom.h b/drivers/hid/wacom.h
index d2398b1cdbb2..1f70b0ef55bc 100644
--- a/drivers/hid/wacom.h
+++ b/drivers/hid/wacom.h
@@ -132,6 +132,7 @@ struct wacom_battery {
 	struct wacom *wacom;
 	struct power_supply_desc bat_desc;
 	struct power_supply *battery;
+	spinlock_t battery_lock;
 	char bat_name[WACOM_NAME_MAX];
 	int bat_status;
 	int battery_capacity;
@@ -160,6 +161,7 @@ struct wacom {
 	struct wacom_wac wacom_wac;
 	struct hid_device *hdev;
 	struct mutex lock;
+	struct mutex battery_mutex;
 	struct work_struct wireless_work;
 	struct work_struct battery_work;
 	struct work_struct remote_work;
diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
index deed513bf5c0..8e52f035b8c2 100644
--- a/drivers/hid/wacom_sys.c
+++ b/drivers/hid/wacom_sys.c
@@ -1824,11 +1824,16 @@ static int __wacom_initialize_battery(struct wacom *wacom,
 	struct power_supply_config psy_cfg = { .drv_data = battery, };
 	struct power_supply *ps_bat;
 	struct power_supply_desc *bat_desc = &battery->bat_desc;
+	unsigned long flags;
 	unsigned long n;
 	int error;
 
-	if (!devres_open_group(dev, bat_desc, GFP_KERNEL))
+	mutex_lock(&wacom->battery_mutex);
+
+	if (!devres_open_group(dev, bat_desc, GFP_KERNEL)) {
+		mutex_unlock(&wacom->battery_mutex);
 		return -ENOMEM;
+	}
 
 	battery->wacom = wacom;
 
@@ -1850,13 +1855,17 @@ static int __wacom_initialize_battery(struct wacom *wacom,
 
 	power_supply_powers(ps_bat, &wacom->hdev->dev);
 
+	spin_lock_irqsave(&battery->battery_lock, flags);
 	battery->battery = ps_bat;
+	spin_unlock_irqrestore(&battery->battery_lock, flags);
 
 	devres_close_group(dev, bat_desc);
+	mutex_unlock(&wacom->battery_mutex);
 	return 0;
 
 err:
 	devres_release_group(dev, bat_desc);
+	mutex_unlock(&wacom->battery_mutex);
 	return error;
 }
 
@@ -1870,11 +1879,21 @@ static int wacom_initialize_battery(struct wacom *wacom)
 
 static void wacom_destroy_battery(struct wacom *wacom)
 {
-	if (wacom->battery.battery) {
+	struct power_supply *battery;
+	unsigned long flags;
+
+	mutex_lock(&wacom->battery_mutex);
+
+	spin_lock_irqsave(&wacom->battery.battery_lock, flags);
+	battery = wacom->battery.battery;
+	wacom->battery.battery = NULL;
+	spin_unlock_irqrestore(&wacom->battery.battery_lock, flags);
+
+	if (battery)
 		devres_release_group(&wacom->hdev->dev,
 				     &wacom->battery.bat_desc);
-		wacom->battery.battery = NULL;
-	}
+
+	mutex_unlock(&wacom->battery_mutex);
 }
 
 static void wacom_aes_battery_handler(struct work_struct *work)
@@ -2062,6 +2081,9 @@ static int wacom_initialize_remotes(struct wacom *wacom)
 	if (!remote)
 		return -ENOMEM;
 
+	for (i = 0; i < WACOM_MAX_REMOTES; i++)
+		spin_lock_init(&remote->remotes[i].battery.battery_lock);
+
 	wacom->remote = remote;
 
 	spin_lock_init(&remote->remote_lock);
@@ -2692,13 +2714,24 @@ static void wacom_wireless_work(struct work_struct *work)
 static void wacom_remote_destroy_battery(struct wacom *wacom, int index)
 {
 	struct wacom_remote *remote = wacom->remote;
+	struct power_supply *battery;
+	unsigned long flags;
 
-	if (remote->remotes[index].battery.battery) {
+	mutex_lock(&wacom->battery_mutex);
+
+	spin_lock_irqsave(&remote->remotes[index].battery.battery_lock, flags);
+	battery = remote->remotes[index].battery.battery;
+	remote->remotes[index].battery.battery = NULL;
+	spin_unlock_irqrestore(&remote->remotes[index].battery.battery_lock,
+			       flags);
+
+	if (battery) {
 		devres_release_group(&wacom->hdev->dev,
 				     &remote->remotes[index].battery.bat_desc);
-		remote->remotes[index].battery.battery = NULL;
 		remote->remotes[index].active_time = 0;
 	}
+
+	mutex_unlock(&wacom->battery_mutex);
 }
 
 static void wacom_remote_destroy_one(struct wacom *wacom, unsigned int index)
@@ -2959,6 +2992,8 @@ static int wacom_probe(struct hid_device *hdev,
 	}
 
 	mutex_init(&wacom->lock);
+	mutex_init(&wacom->battery_mutex);
+	spin_lock_init(&wacom->battery.battery_lock);
 	INIT_DELAYED_WORK(&wacom->init_work, wacom_init_work);
 	INIT_DELAYED_WORK(&wacom->aes_battery_work, wacom_aes_battery_handler);
 	INIT_WORK(&wacom->wireless_work, wacom_wireless_work);
diff --git a/drivers/hid/wacom_wac.c b/drivers/hid/wacom_wac.c
index ab89a11d6740..6066551aea09 100644
--- a/drivers/hid/wacom_wac.c
+++ b/drivers/hid/wacom_wac.c
@@ -95,6 +95,7 @@ static void __wacom_notify_battery(struct wacom_battery *battery,
 		       battery->bat_charging     != bat_charging  ||
 		       battery->bat_connected    != bat_connected ||
 		       battery->ps_connected     != ps_connected;
+	unsigned long flags;
 
 	if (changed) {
 		battery->bat_status = bat_status;
@@ -103,8 +104,10 @@ static void __wacom_notify_battery(struct wacom_battery *battery,
 		battery->bat_connected = bat_connected;
 		battery->ps_connected = ps_connected;
 
+		spin_lock_irqsave(&battery->battery_lock, flags);
 		if (battery->battery)
 			power_supply_changed(battery->battery);
+		spin_unlock_irqrestore(&battery->battery_lock, flags);
 	}
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

