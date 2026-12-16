Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437756;
	b=Vk7Wmpc6NwwbFysTCa1E7Lw5cbltLkgM5P1XZm/cPoT1TUyDVuz1Owxd/WwmbCPzUeI3
	 wn9L0hdfkKhGP2nflpJKfWRVvROyCuxK3b0ZOq4N+oDcGQnGshWls4XtXQbV7Wvcagt5G
	 zktECrKviUmvGNF/JaBJPK608MaUbtUFxLMfbINkG2mc/aulRCzOEXsp1+9GI8TbhGLtr
	 gscp0/RGXCh29tNfV1F5X0oO3+gavthXTXiuBfmzm8Za5ooLoyVFlX3RkJlI2UGfbzhVN
	 Wj3K8pihkmuG68+qxJM5pU/NkdN4p7KrVphCuuincGesKyOnGdMapEtDRenvyH/RKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
	b=hiilkkmNCXJQgYygRoAdBUmum/Oa8qtwK2+2U3L2SCoVLs3woMuFCBtP3NGNqgiNt0BL
	 DKRXiCAzMC/m0FyPRThHx3nyFTANVBL1geqx90nA8ltW0ajGq+YRBCNwMNjTY8BpbeD+I
	 pQggWhe4PEfrkctdkd8rkOGbQMcl4n+zwrW4BA4+XIKuwS5e05GKWEbgkeEYolAeF+k7N
	 h/B9LoGfhz1gA3oD4osmcVkxX8XNamu8gfLRS6gGAlXaYLESULBlenXr86xoOarov8kfg
	 VI7eJ/fcii5n2XlsguTrbFotJEdC30+CL6M2y3qJjyC264nTBiU3fE83CY6+QiD5pCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FE1606A329
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 16:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FE1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1850715e9.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 08:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797437754; x=1798042554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=gVsuxMZoTUMGsYmbj245WB6z/xg9BDDxjWTrluMSoF6KqKVMv72VFxQ+0Nkt4NHYGF
         poMgQXyMX9UdMSPnTVm+ZbkQ0dX+PP2dxfBgrSuxVJs1UPcS9KkoZvlzl8wUxC8SmtMg
         WFGuw1BweOeqZJ8kCSff6RhrUojINRZXev70t2xRRdgl8tfvCYXk8Dm6xdtWXjHa13LL
         4fSlEe492FdRiaKDDFb4DVeGi+CuLdJpVfrdSSaGr+JmIGJ8TF1YcQmsNLtIoXXQJtqQ
         LY+tCzeTkNxgtr6TPNkFE9YQEIdfjMb7heLOHnwadPbhIMwsQdH9TLhPfMkCqdrBKVK9
         1H1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437754; x=1798042554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=nmIt/OlLDgykQGrI57/rDA22jyz6mb4ttz+ZrLd2vvTf5F6Nw5slglDGbQi51m8Q9/
         1oZNkoqzaOpGrkok2703XVG5vAXNTILescFeGns0uJ/XNWLWLkQ0XH1vrG2uADBaS7ct
         PrCCjWjHsgTtC7y2ZhRaYHlEZVLGiFQuA+H6SUA4rXxdMueK2uszFvlJE9kbwYszdwwZ
         kNlOUMX3qR1eJ1Kjf5K1EIBe5VTQLpiSQpoF5t8oEqcUuDdERvGnhw5GDaA0IvByUz5J
         BkrF766o86gDm1KCER4XjFOgwIst2BjzsocubH729a+OGy+PXmXPsfV5GTIKsBLSvov5
         +pIQ==
X-Forwarded-Encrypted: i=1; AL+hErEgbzP4K+Ot3urdi6K7qNe/lvdMLOBHbxTzT55mOAe05XAKd8LHlkxkeABBlCtlrAtYh2nvBaWUekZzwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5djxwTfOT5rpsbL7PquGUdEp3gf3vemZO7IaMoFPd9oy9z3sL
	Fm040e7pB4o5eT3YiJU1Cd4Q5JTOVfcktAA/kSwa1WpP+ZK45heMkzZUVWeTGznDkWU=
X-Gm-Gg: AZFdTZf6wVCgaq3PHZrAjkivo7f8bf3UlVFpaGzthq/IFdfILIMTfv+b8hRBKNwgPtZ
	MsPfjRWfDC14VsOiqr/SMhJ+Qfdgc9mlkafm/SAuXGNNjM0Jlwou/S+Iw+Hd96apmwXTtbcsCjx
	rnBHQNyzSoDAOGCoXPAv3/Ke04t1EGJzzdqm0iLLCebZyJ5Fk0s2WIH1tttwc+uXWPwaTpAPlxV
	TTGYzzqEOurCWCw+Jb2jSRES+2Ymfvd2rW4PJ+q0ETyT9sYQMNuF/eNAEAQxr2Zonz+2R5Urn3o
	LTWiBfnDq055AaFeNCVkAM+dWC2JU6sjnxOdxUdnaaLRq5+mEHcZuZqfmqBsINcnlxUFzb+2k5w
	3PBhB6Eiv8KGLQg2pXMgrvYSKGFID6OoLLC5e3Ewo2r40Vujs93t4RDzhh7zWLU+r1h174F7eUc
	9mXXIpI3oHjsNemmgbqkFHW4m3pW1EFW2wRocU428ZGzc9uXqkHz/b4YcG97g7NZo3Z4tnOJ++j
	wd6FPgH1ZBcERgJcTYsCtcqED5xsPWOiAlqWo10KsrwDYFhqBHal9tA9ra/48rGh1Kv2R8Czh7T
	sn30mOb65WjlvwJqoHIRn/FWxYH0AfrG9lvm5mDQE/3SIp+29J8CQrI+R0sg8aNpU8x/bukRWA=
	=
X-Received: by 2002:a05:600c:848c:b0:4bd:9905:f065 with SMTP id 5b1f17b1804b1-4bd9905f0b6mr9627775e9.0.1797437753663;
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
Received: from box-zli (78-199-60-143.subs.proxad.net. [78.199.60.143])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm1466995e9.1.2026.12.16.08.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
From: Zixun LI <admin@hifiphile.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
Date: Wed, 16 Dec 2026 17:15:51 +0100
Message-ID: <20261216161551.1120431-2-admin@hifiphile.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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

kbd_start() is called by the input core when a keyboard is connected,
uninhibited, or released by a process that grabbed it, to set that
keyboard's LEDs to the VT state. Before commit 5235552273e6
("tty/vt/keyboard: define LED triggers for VT LED states") it did so for
that keyboard only. Since that commit, with CONFIG_INPUT_LEDS and
CONFIG_LEDS_TRIGGERS, kbd_update_leds_helper() ignores its handle and
fires the kbd-* LED triggers, so the LEDs of every keyboard are set to
the VT state.

This breaks the LEDs under a display server (X.org or a Wayland
compositor), which drives the LEDs itself. When its lock state differs
from the VT's, typically NumLock on in the session and off on the VT,
connecting a keyboard or ending a grab on one turns the NumLock LED of
every other keyboard off while NumLock stays on. The display server does
not write the LEDs again until its own state changes.

Set only the LEDs whose class device belongs to the started input
device, walking the triggers' LED lists as led_trigger_event() does.
kbd_led_trigger_activate() still sets a keyboard's LEDs when they attach
to a trigger, and kbd_propagate_led_state() still updates every keyboard
when the VT state changes.

Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
Cc: stable@vger.kernel.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>
Signed-off-by: Zixun LI <admin@hifiphile.com>
---
Tested on the base commit below in QEMU, with uinput keyboards A, B and
C, the VT NumLock off and on, and A's NumLock LED set to the opposite of
the VT's (test program in the reply to the bug report):

                          before          after
  grab release on B       A rewritten     A kept, B = VT
  keyboard C connected    A rewritten     A kept, C = VT
  VT NumLock toggled      A, C follow     A, C follow

Also tested with Xorg 21.1.26 (xf86-input-libinput) driving A.

 drivers/tty/vt/keyboard.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
index 51d6d4251..d3a847d22 100644
--- a/drivers/tty/vt/keyboard.c
+++ b/drivers/tty/vt/keyboard.c
@@ -1133,12 +1133,36 @@ static void kbd_propagate_led_state(unsigned int old_state,
 	}
 }
 
+/*
+ * Set the LEDs of the keyboard behind @handle, and only those: the LEDs of
+ * the other keyboards may be driven by someone else (a display server) and
+ * must not be reset to the VT state when this one is started.
+ */
 static int kbd_update_leds_helper(struct input_handle *handle, void *data)
 {
 	unsigned int led_state = *(unsigned int *)data;
+	struct kbd_led_trigger *trigger;
+	struct led_classdev *led_cdev;
+	int i;
 
-	if (test_bit(EV_LED, handle->dev->evbit))
-		kbd_propagate_led_state(~led_state, led_state);
+	if (!test_bit(EV_LED, handle->dev->evbit))
+		return 0;
+
+	rcu_read_lock();
+	for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
+		trigger = &kbd_led_triggers[i];
+
+		list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
+					trig_list) {
+			if (led_cdev->dev->parent != &handle->dev->dev)
+				continue;
+
+			led_set_brightness(led_cdev,
+					   led_state & trigger->mask ?
+						LED_FULL : LED_OFF);
+		}
+	}
+	rcu_read_unlock();
 
 	return 0;
 }

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1

