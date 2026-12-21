Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860603;
	b=4J7IakomsM1Grrli7VrKCuwJHsVpf0Ik4gKgqNCAuqb0lGkOnwDlzWZRx+1ThahTvx2t
	 4GbLVS6beXnlZ/KhF4Hv2mips5i/L5F6boRzMOI9TB+3Q1xHr7Yrj4g2zSiugpGEXaai+
	 a6BJ5GSqNVcasHtDvQqWCAYMYBRSXA6AOTAOQFnqprR183Ha2smvyaZfriI19psJl7xA8
	 YS5ePIrWFke6c2IdnUTOjP7ZeLQgKSBko270jgAdISI1GrQLZjWMQZoCQh4P3jqKurXZ+
	 PIQtibkbEEl5JVuoy4Yz49A+FzX0JEHA6adDnx9GM66rCBt/yPLAwbaHZIfQpVNbEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860603;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=FX7rpXpXh+5EWCKXlAEVhjYij9TetfR9nnrZoNFxMZM=;
	b=UByfgbYwJI9x/9VJjKwJaklkSn5lb0BB4QRsYmJwwO3oB3hUNB8CUyPZ5ARgP0cCHboV
	 1dJp6TIRc4XyAFetx0XW7JwZArj8t4YTJ7dPLXP6CCHKsGTqceqPkuDz7B8sYyGrp/V28
	 D+e9V1ieh5gXrHQ6xMX7nii2u6MyG/UyHONzkr5ExZMQo6vWXzLNq3CCVF63sI5xNbPO8
	 8itVidH2fq9XQ3lpW4tNqGgeDOHepUuBvMmuJy/kLr8jEqWGihzMoC/WkXB1dYBK+ns+I
	 LQf1yXxpdaI/MzYjill2KIYPLqasCI44lmTYTGkBtttykS2dpK/l4DzcoPjvGQ5kTTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AFFfSArv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YflojFAa;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84976606A31A;
	Mon, 21 Dec 2026 13:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84976606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AFFfSArv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YflojFAa
Date: Mon, 21 Dec 2026 14:43:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797860600;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FX7rpXpXh+5EWCKXlAEVhjYij9TetfR9nnrZoNFxMZM=;
	b=AFFfSArvL/WKgsY+wF2CffhfkmMrlu+XghvLa8HTHle4k1IzieaVi45zGPszaneCbDu/Ck
	72MFwQzwr9j8CmOd/8Zntij7fD8b9KUBM7LJrQqYFe1fDwyPCazeMrYUI+dExOSbPXG+Cl
	kvNChR94Au8AfTJNlJMGxx3Vt+Z0blCojXlvBlLe2rDhihUqqGfYcY+6WPf0DkmVxk1kI6
	yK4d5XOR9rEBt+gV+2O2QDaUPBHmf+cegQ2FpkqRJseAWorlY12YRS8Cfhi8vSlwK4Ud+S
	f93gXytSW7wZxY2YRaguxHMcRWdtxeCnUZtRcJ5zunU1uGm/KIge2Bb9xvlUzA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797860600;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FX7rpXpXh+5EWCKXlAEVhjYij9TetfR9nnrZoNFxMZM=;
	b=YflojFAaZ6TNo2lCRmKPzlF2R4X4tgIXTBJi6Js3Z4x9aSjHcFk7RTzHQN0Deym2RGPBi8
	HGQerB5pJ01uXkBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Hillf Danton <hdanton@sina.com>,
	syzbot <syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com>,
	edumazet@google.com, linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>,
	netdev@vger.kernel.org, syzkaller-bugs@googlegroups.com
Subject: [PATCH] vt: Use a workqueue for LED events
Message-ID: <20261221134318.sOfPiT5x@linutronix.de>
References: <6b259cc5.630be696.1b3e02.005b.GAE@google.com>
 <20261219063504.613-1-hdanton@sina.com>
 <aydchExTWvf8cxX4@google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <aydchExTWvf8cxX4@google.com>

syzbot trigger a lockdep deadlock report input_dev::event_lock vs
tasklet_sync_callback.cb_lock on PREEMPT_RT.
Based on report it would require the input_dev to inject an event into
LED device which is currently serving as a tasklet. lockdep came to the
conclusion since alloc_skb() disables BH and enabling it would trigger
the path but there is nothing in napi_skb_cache_get() to trigger that
path and an interrupt will also not raise the tasklet in this context.

Replace the tasklet here with a workqueue to avoid the warning. Use
WRITE_ONCE() to update ledstate and READ_ONCE() to read a local version
which is not changed while evaluated. This avoids the need of disabling/
flusing the workqueue. The unbound workqueue can be scheduled on
any-CPU, there is no need to execute it on the current CPU.

Reported-by: syzbot+96b008441cedac4f8fb4@syzkaller.appspotmail.com
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---

On 2026-12-19 20:42:32 [-0800], Dmitry Torokhov wrote:
> I have plans to convert the tasklet in keyboard.c to a work struct, but
> I do not believe this is a priority really...

Maybe this?

 drivers/tty/vt/keyboard.c | 47 +++++++++++++++++++--------------------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
index 51d6d42519cfc..63b56b6884693 100644
--- a/drivers/tty/vt/keyboard.c
+++ b/drivers/tty/vt/keyboard.c
@@ -132,8 +132,8 @@ static const unsigned char max_vals[] = {
 
 static const int NR_TYPES = ARRAY_SIZE(max_vals);
 
-static void kbd_bh(struct tasklet_struct *unused);
-static DECLARE_TASKLET_DISABLED(keyboard_tasklet, kbd_bh);
+static void keyboard_led_handler(struct work_struct *dummy);
+static DECLARE_WORK(keyboard_led_work, keyboard_led_handler);
 
 static struct input_handler kbd_handler;
 static DEFINE_SPINLOCK(kbd_event_lock);
@@ -396,7 +396,7 @@ static void put_queue_utf8(struct vc_data *vc, u32 value)
 /* FIXME: review locking for vt.c callers */
 static void set_leds(void)
 {
-	tasklet_schedule(&keyboard_tasklet);
+	queue_work(system_unbound_wq, &keyboard_led_work);
 }
 
 /*
@@ -1080,11 +1080,11 @@ static int kbd_led_trigger_activate(struct led_classdev *cdev)
 {
 	struct kbd_led_trigger *trigger =
 		container_of(cdev->trigger, struct kbd_led_trigger, trigger);
+	unsigned int local_led_state;
 
-	tasklet_disable(&keyboard_tasklet);
-	if (ledstate != -1U)
-		led_set_brightness(cdev, ledstate & trigger->mask ? LED_FULL : LED_OFF);
-	tasklet_enable(&keyboard_tasklet);
+	local_led_state = READ_ONCE(ledstate);
+	if (local_led_state != -1U)
+		led_set_brightness(cdev, local_led_state & trigger->mask ? LED_FULL : LED_OFF);
 
 	return 0;
 }
@@ -1192,7 +1192,7 @@ static void kbd_init_leds(void)
  */
 static unsigned char getledstate(void)
 {
-	return ledstate & 0xff;
+	return READ_ONCE(ledstate) & 0xff;
 }
 
 void setledstate(struct kbd_struct *kb, unsigned int led)
@@ -1286,14 +1286,14 @@ void vt_kbd_con_stop(unsigned int console)
 }
 
 /*
- * This is the tasklet that updates LED state of LEDs using standard
- * keyboard triggers. The reason we use tasklet is that we need to
+ * This is the workqueue function that updates LED state of LEDs using standard
+ * keyboard triggers. The reason we use workqueue is that we need to
  * handle the scenario when keyboard handler is not registered yet
  * but we already getting updates from the VT to update led state.
  */
-static void kbd_bh(struct tasklet_struct *unused)
+static void keyboard_led_handler(struct work_struct *dummy)
 {
-	unsigned int leds;
+	unsigned int leds, local_led_state;
 
 	scoped_guard(spinlock_irqsave, &led_lock) {
 		leds = getleds();
@@ -1301,13 +1301,14 @@ static void kbd_bh(struct tasklet_struct *unused)
 	}
 
 	if (vt_switch) {
-		ledstate = ~leds;
+		WRITE_ONCE(ledstate, ~leds);
 		vt_switch = false;
 	}
 
-	if (leds != ledstate) {
-		kbd_propagate_led_state(ledstate, leds);
-		ledstate = leds;
+	local_led_state = READ_ONCE(ledstate);
+	if (leds != local_led_state) {
+		kbd_propagate_led_state(local_led_state, leds);
+		WRITE_ONCE(ledstate, leds);
 	}
 }
 
@@ -1598,7 +1599,7 @@ static void kbd_event(struct input_handle *handle, unsigned int event_type,
 			kbd_keycode(event_code, value, kbd_is_hw_raw(handle->dev));
 	}
 
-	tasklet_schedule(&keyboard_tasklet);
+	queue_work(system_unbound_wq, &keyboard_led_work);
 	do_poke_blanked_console = 1;
 	schedule_console_callback();
 }
@@ -1669,12 +1670,11 @@ static void kbd_disconnect(struct input_handle *handle)
  */
 static void kbd_start(struct input_handle *handle)
 {
-	tasklet_disable(&keyboard_tasklet);
+	unsigned int local_led_state;
 
-	if (ledstate != -1U)
-		kbd_update_leds_helper(handle, &ledstate);
-
-	tasklet_enable(&keyboard_tasklet);
+	local_led_state = READ_ONCE(ledstate);
+	if (local_led_state != -1U)
+		kbd_update_leds_helper(handle, &local_led_state);
 }
 
 static const struct input_device_id kbd_ids[] = {
@@ -1724,8 +1724,7 @@ int __init kbd_init(void)
 	if (error)
 		return error;
 
-	tasklet_enable(&keyboard_tasklet);
-	tasklet_schedule(&keyboard_tasklet);
+	queue_work(system_unbound_wq, &keyboard_led_work);
 
 	return 0;
 }
-- 
2.55.0

