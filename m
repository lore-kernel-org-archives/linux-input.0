Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526256;
	b=p9Q/gKXm3HM+lxN3cHdFcRENI9qgr7Vf7n/bPKZnV0hy6d4g3zzrC+WwdgKWF+U1jF25
	 1FfQFtvyJGsjBJS6RcL0cylTL3dfp51HEekAyqyQkQd1I4XLpYvspgNgyNjBgwyNttjKc
	 S/67os8aRBONtcD/od3XE+PZBl6hpyF7EzENay6DnX/Y5Ehq4sHhF1zZ+M/vwb4M1oIxs
	 PNCA2/iL8AKKyYIAlqSNMCEmRRMnS51LS3Lp2I7DqCgYh8gohjSfXdt3yMmymyeDZIeaR
	 XBR0gZ/PhLmSJ4eK/HMCilHtPIZ8fjv03Ntr9peu1N5zVyMPd7XN/RtPBVzjUAJaJPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdRo7uIMdC3dGeeVANEthsmkgNLYvpGTwxVGikZnKfg=;
	b=x6z4Hy2msvkfkyrhuo1iqqM3zuufo0IhEIibJHSibPWdaSAU70q+Q9xNOpPSCZWIKxur
	 HISKuFW5/LhQtkoj895bSBhhC8fR2FNR2T04GdCAoIvZKjcHmrdMks2MwEN0oLdUIBBjD
	 ubiktuXdiIEK0zHFz6hkFthBcBz0p0Wawo3qoW9rzyoAp1zhCNuuy8nfFOnsi8uv+gHVq
	 UuIsR4cHWzLe1SXnBstR1iNOaZQ8UA9iGqWlRtXJ2sMHdTbKuGq9MsV2/Ni95P9gt3Iyo
	 ehkiQWGvvM2paM4MC/aOXTNYPuJhx1i9tvBJR0CRMOExoNx61r3Huwt+n5aVjAPqPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wf3/9yxA";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8F9606A68F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 06:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD8F9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wf3/9yxA
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so2408665a12.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 22:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526255; x=1799131055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdRo7uIMdC3dGeeVANEthsmkgNLYvpGTwxVGikZnKfg=;
        b=Wf3/9yxAQU/CTErVZxPQLf2rFdRjNjD/Ln+0m9NXZ4+mZgn86PUPxDGgKwX1lnAaAl
         pUVQHLe77cIILur4apKom8QMiDC9Gf4NSm5SFTxCV1MqAonxq/M87D+zWimYzY5qYj9U
         GDT4NHVBJKPZ8XRU6muFYV5/o2DvWpp1WxDyrxUVPkU7EuXtO2ijZQgIVTW/GZ7JO7IT
         jcxvXjqTV8PMHiAXiutiZwhtH58pliU4GRhx4IbQO39HvBuHrCEXf8oQ2g57hW1TJIWK
         8q9kVXjipO0BwpO5gkWjsQ/yPhf+9KrJfm3kICJGtekTdeaWPzgH/8PqrEHLdAQHJVNI
         mKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526255; x=1799131055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdRo7uIMdC3dGeeVANEthsmkgNLYvpGTwxVGikZnKfg=;
        b=bvgHiByOTMKA0v6daN6lRA17Cf+gFo35Ei8mghOQ++z0MSngKHJaQPCbeFKgCkVZs9
         PF5jwNB30Dhd/xhwBEOJlJHxi1z0b/Hilu8RquC3hBWoRpXeQYkH19dwqdPuQFq+So/L
         UkCSW2/sFzKXmecbAf2QNlZdAWOwTLsjHamE4mINEuWFcOesihSExp7RUVDrP48Kex+n
         VA7W4SnceVPDx6eVWxsQ+WhI9vZov52sr54PrRL2UAevx7u35+RfbvHuoMGN/UDreBR5
         NJ2/7NMccMP6sDM1WsDgUZvGUgDyUYsOslQmxDxbsgptppaskM6gtaqnIDH853p2op4v
         5sbQ==
X-Forwarded-Encrypted: i=1; AL+hErFJI7mfeorhGWhW7Ht1yrnnIeSG/GNenVQXp3t39zkKV0bznCihmbyp9qZbhHKIWZEWwmNZ/KHB4StL8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFLW/IlKTo5iBdDb4IioSIr8tt73GhoaeMjCC542LndQ+FQ0vJ
	f4FusMJs9sbMqpORX1fHtCUIKz0rqTYCsmHESQK+g8LbTgXN4tS9Eu1Q
X-Gm-Gg: AZFdTZe7pDfH1FxE0zTsgW5p1AOGxWUx4G8zBH/c8Ix/tjfcDXV8pk+t/7XLieTktpZ
	3b2Mp4vqTZCU5g79FDehkoC7ll+EUlYVzVOwvHowaZNaVaqtxhN4WlkrEFtbyC/y1b5mcHJCRUt
	VF3krKJXb/P5evjXD5M/4H/3y5Q8+uDyw2PBHWvKxby0Mje5rTkJLvsuCzUZJuLZvIfDcGEUnI0
	Aqkc0DqkPXsdtt/Dc+Mzfqjvfuwmy4+AFNJyuwiz1IQNMiGhvgt4UL/zO75cyPMRK3h6jpF54df
	uJ6lkLlOH+1l9VzCKtJwifR5Tis45Xvpk3/xb70Zmr3DSMSyXgBbmJDV09gTbX6/JmKfmAm8pZW
	I0MEc63ETcOIfxGG0tcFp9NNqzQ4mZ6cHIuQifyidfcxK2SxtrF3z7ud+TlrEjSHt5IU+BO7CE5
	s2GIiZyCZVX6a3MqDnw8ISCvm+YBOyvPUr6f6uYUWxXbFrDxsY0jc3WsMzE8ef4FyRi47rrpNkB
	prtIVjLnJJ35zFQPUoYKIvcjy5jBUxTczZmyxdBCfd4HYTZ1rEDuqIy0q+vIBROg05rfGGdFIFP
	ZsjW/R/cBe2NknBKhhPy8L+WvRcYM5I30vdv/E2ZcnNlLcf5Dh5Hm1kMdQ7ZXAOUNYu1hr/eoQ/
	9XBz6Ihvx578QE7PzIDoq2Y2cF0QXqxRmNTG/aXmuhCRKxzmJdgRqtGR3SVAeuWFOyUURgh9E18
	OF5BEyccX/uOKLVgLJ/F3vZbSUiHBVbvyxgnlU8M0KiTiqfJb73tO1P3x74Tnz+sRuQz8=
X-Received: by 2002:a17:90b:180c:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3bbbb9da875mr17088680a91.54.1798526254751;
        Mon, 28 Dec 2026 22:37:34 -0800 (PST)
Received: from spark-da2e.tail8e743c.ts.net ([211.105.22.106])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm8796498a91.12.2026.12.28.22.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:37:34 -0800 (PST)
From: Jinmo Yang <jinmo44.yang@gmail.com>
To: ping.cheng@wacom.com,
	jason.gerecke@wacom.com,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: killertofu@gmail.com,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jinmo Yang <jinmo44.yang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] HID: wacom: serialize mode changes with device removal
Date: Tue, 29 Dec 2026 06:37:24 +0000
Message-ID: <20261229063724.61200-1-jinmo44.yang@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261005035912.910925-1-jinmo44.yang@gmail.com>
References: <20261005035912.910925-1-jinmo44.yang@gmail.com>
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

A mode change on one interface stops and re-registers both the pen
and the touch interfaces. Removing the other interface only cancels
its own work. The worker can therefore keep using that interface
after HID core releases the driver's devres group.

KASAN reported a slab-use-after-free in wacom_mode_change_work()
when removing the touch interface after the pen worker had read the
sibling pointers. A reference on the HID device alone would still
allow the driver's private data to be freed on unbind.

Serialize mode changes with the entire removal sequence. Taking the
mutex after hid_hw_stop() would allow the worker to start the device
again and rearm init_work behind the removal path's back.

Disable our own work before taking the mutex so that we can wait for
a running worker without deadlocking and subsequent reports cannot
queue it again. Check for missing shared data in case a previous
attempt to re-register the interface failed.

Fixes: 4082da80f46a ("HID: wacom: generic: add mode change touch key")
Cc: stable@vger.kernel.org
Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
---
Thanks for the review, Jason. I've rebased v3 on HID for-next and
used disable_work_sync() as you suggested. It prevents requeueing
during removal, so the second cancellation in v2 is no longer needed.

I also implemented and tested a shared mode_change_work. As you
anticipated, the changes went beyond moving the work item. The
worker releases both interfaces' input resources while it runs,
so the shared data has to outlive those resources. Removing one
interface must also leave the work item available to its sibling.
My prototype held a reference per bound interface and drained the
work only when the last reference was dropped.

Keeping the shared data alive across mode changes also meant
deciding which state to preserve. I saw two regressions in UHID
tests of that prototype.

- After I reattached the touch interface, it was back in direct
  mode. An auxiliary interface requested indirect mode, but the
  worker was never queued because the shared request still said
  indirect. The duplicate check needs to account for the mode of
  the interfaces being reconfigured.
- After I muted touch and removed the interface providing the mute
  switch, the re-registered touch device still advertised the switch
  and ignored touch input. The driver needs to track whether any
  remaining interface provides that switch.

Both cases worked with this patch. The driver-wide mutex can delay
removal of an unrelated tablet during a mode change. Would you be
open to taking the removal fix now so it can be backported to
stable, and discussing the shared worker as a separate follow-up?

I tested with UHID, KASAN and lockdep in x86-64 QEMU guests. With
a test-only delay after reading the sibling pointers, the unpatched
kernel hit the UAF in 3/3 boots. The removal test passed in 3/3
boots with this patch and in 3/3 with the delay moved to just after
stopping touch. I haven't tested physical tablets or older kernels.

v2: https://lore.kernel.org/r/20261005035912.910925-2-jinmo44.yang@gmail.com

Older trees without disable_work_sync() need an alternative such
as the two cancel_work_sync() calls in v2, before taking the mutex
and after releasing it. Trees without guard(mutex) also need
explicit locking and unlocking.

 drivers/hid/wacom_sys.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
index 5bacd016c686..069cf87b33aa 100644
--- a/drivers/hid/wacom_sys.c
+++ b/drivers/hid/wacom_sys.c
@@ -789,6 +789,7 @@ static bool wacom_compare_device_paths(struct hid_device *hdev_a,
 
 static LIST_HEAD(wacom_udev_list);
 static DEFINE_MUTEX(wacom_udev_list_lock);
+static DEFINE_MUTEX(wacom_mode_change_lock);
 
 static bool wacom_are_sibling(struct hid_device *hdev,
 		struct wacom_hdev_data *data)
@@ -2879,14 +2880,23 @@ static void wacom_remote_work(struct work_struct *work)
 static void wacom_mode_change_work(struct work_struct *work)
 {
 	struct wacom *wacom = container_of(work, struct wacom, mode_change_work);
-	struct wacom_shared *shared = wacom->wacom_wac.shared;
 	struct wacom *wacom1 = NULL;
 	struct wacom *wacom2 = NULL;
-	bool is_direct = wacom->wacom_wac.is_direct_mode;
-	int error = 0;
+	struct hid_device *pen, *touch;
+	struct wacom_shared *shared;
+	bool is_direct;
+	int error;
+
+	guard(mutex)(&wacom_mode_change_lock);
+
+	/* A previous mode change may have failed to re-register us. */
+	shared = wacom->wacom_wac.shared;
+	if (!shared)
+		return;
 
-	struct hid_device *pen = rcu_access_pointer(shared->pen);
-	struct hid_device *touch = rcu_access_pointer(shared->touch);
+	pen = rcu_access_pointer(shared->pen);
+	touch = rcu_access_pointer(shared->touch);
+	is_direct = wacom->wacom_wac.is_direct_mode;
 
 	if (pen) {
 		wacom1 = hid_get_drvdata(pen);
@@ -3004,6 +3014,16 @@ static void wacom_remove(struct hid_device *hdev)
 	struct wacom_wac *wacom_wac = &wacom->wacom_wac;
 	struct wacom_features *features = &wacom_wac->features;
 
+	/* Our own worker may be waiting for the mutex. */
+	disable_work_sync(&wacom->mode_change_work);
+
+	/*
+	 * A sibling's worker can restart this interface and rearm init_work.
+	 * Exclude it from hid_hw_stop() until wacom_release_resources()
+	 * clears our entry in the shared data.
+	 */
+	guard(mutex)(&wacom_mode_change_lock);
+
 	if (features->device_type & WACOM_DEVICETYPE_WL_MONITOR)
 		hid_hw_close(hdev);
 
@@ -3014,7 +3034,6 @@ static void wacom_remove(struct hid_device *hdev)
 	cancel_work_sync(&wacom->wireless_work);
 	cancel_work_sync(&wacom->battery_work);
 	cancel_work_sync(&wacom->remote_work);
-	cancel_work_sync(&wacom->mode_change_work);
 	timer_delete_sync(&wacom->idleprox_timer);
 	if (hdev->bus == BUS_BLUETOOTH)
 		device_remove_file(&hdev->dev, &dev_attr_speed);

base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
