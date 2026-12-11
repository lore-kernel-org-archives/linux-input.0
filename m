Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021527;
	b=DhDyb0E2S1ZycQwzRA9EbbUqDgEjD3eYz325oNJKQtwNnHkbocGS8SKgDm8+nLxW5gx8
	 tT+5y1melAjQ/RZ6AIgBm3ALZuBAbBw87qdTMTgK/DQAANMvSC9xiLCc/zuru3N+ByHyt
	 uArETPDU12OMt55p5ZtcD6ekVo1QJvcqa1LuPpJVyqZdnQhBolWUQdn4PJlrdN6ufvdbR
	 iM1HvQjuaCTq6EOB4qBor0suLFdgBAdQc7dsLl9C5Ffq02o7hqX47aYor70ZpvE4SzQHL
	 RwrKvzGW9yCCg7x5dR9SgCcPfFi6yR70NkDuPyJpi/TpXHZdSrSJ1k+G1vglUK2vxhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qB6rookqLBwvB2K6b927TIvn/Jj5ivT2L5yg1vrJoIs=;
	b=L0gKceaQAZGuR1PbvamovKACQPV7LvaVeFANVHlxow5ZmXpmoEBR8ne/lGfLUwRGVp15
	 iZHFatfqv4AYmAX328YPkAc1TOWtRo8UZGRi2MuLG497cHoK9WpAbU5PbjuZEUQFQltqn
	 U7/YkrNC1bGNpNtCYzqch+vXjXeuHn5Nac7Eysn+qlqqlYvsIKTZCitBtetQZ2PO1yKx/
	 ltat7x0aCinVdLtHvN891DrGY+gr0GImuygR5wFd3QRd7wtUErPbajdJAlSOAeSmIrP9G
	 BFxTqhyxp5QMq8JfdUE+IK35sya8NSQCLTXvVwqf71sVgW+l9/QX1bmAYBPe4NvO7PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkg3+LP4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E143606A682;
	Fri, 11 Dec 2026 20:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkg3+LP4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021527;
	b=HpjA1oDyQXzpNqJ1/Es5Oo9woMiXqiwU0lmjHTKec0/C0WN7ggBVlAWVAU9WoxLacL2n
	 7UbeQRPYUpxouXuBevR7ApWV+9yzzwvoBHbFHteHm5MLwngWr31n+pOcWsoVJusFLrVkA
	 8e7Jq8IvsP9GDPZUrQMgkgnSA8VjuT+aDDHgzqa8cBjieRXYL6zPctYmck1XWX/jOknzu
	 eDm5bMoDKYXvaftdabCGm1maentZU923wS0EY8ZNoo800II6M3JwUArMfxT38MDiqYVMl
	 5etERJ+XkeTjrgoGuu/2o4NlpAwUR7nrOV2vT5QduuGS7xvxpXbzkJZT+xCiBqDJ3sQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qB6rookqLBwvB2K6b927TIvn/Jj5ivT2L5yg1vrJoIs=;
	b=S8KNGby1gzyYrEYD/+SVDZ87445faiFEPEZIaVhcx65+xoF+8NJBmJt3NHrmeNAsBAqO
	 Tatr99wYHXpbKSkYvuVIekkFz2noNsalSiANzcW97dAUsqbIiYW4X/OaA28FUN/gMImJW
	 V3tcGnECVh8/jkt6nSlBY1dGR1WuQG9G3Xhmw2SJe2S2vy8aR1qYu/ryl9hGa4Ua440R+
	 YW2F0xJ0wN07SHCEknkPcsLDHcs1EEjMdxdRq/ix+e3qmRTjZLxDgyOWKrcQq1oqdb0GU
	 7sZNwNKu1WM4yO0sFE/sDwFyg7YaPb8BFNKhvwfbQ7RFMfw+9uCY9O6kgbmL+F4W8oQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 181E31F01571;
	Fri, 11 Dec 2026 20:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021527;
	bh=qB6rookqLBwvB2K6b927TIvn/Jj5ivT2L5yg1vrJoIs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lkg3+LP426dA54YqzLGxGlWPeOrLP+AoKnNStdi37jzhJSX6v06xEAaCCeyJlU/CR
	 ljXgbXvmhS15joeVpfvN/2rhaXBxbMIg7OOJCOl6MtjbiTBIWhiSXExC4gGIESrNg4
	 oCncpjOPttBORv7tFO12kJJL+zMp3E29F5WR/WhfJOjbp0ww8lxUSCBRMm/kXzVeC0
	 uEQkqWtA8N9d1+cNe4IQ0ubqDFBBOyCIyquaG9C23ODGxkggWCs0V9B4A4OM4t1KMX
	 yjXCymJ/8QHXc1WFkxLnn1LHbbalIAVefZOCSU4PaKQ+NiaOsJsION6HdtefrGpCFK
	 igMN4F73Jl4nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97A0952A6A;
	Fri, 11 Dec 2026 20:38:45 +0000 (UTC)
From: Andrei Aleksandrov via B4 Relay <devnull+aladex.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:38:46 +0100
Subject: [PATCH v4 2/2] ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume
 ring in the driver
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-gsx1000-v4-2-3a666a1d548a@gmail.com>
References: <20261211-gsx1000-v4-0-3a666a1d548a@gmail.com>
In-Reply-To: <20261211-gsx1000-v4-0-3a666a1d548a@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Andrei Aleksandrov <aladex@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021524; l=7806;
 i=aladex@gmail.com; s=20261127; h=from:subject:message-id;
 bh=huhsH5/Qfbk4/hlYubturFGbEUoHZaAk0tAIUns8vU4=;
 b=DrfQiqcMmCEL2AB6eie1b0gNUtDElz+W+Wsy3p7u8lFA+m7GuAdnqUCJ+f8+74L5+GoeXO8oo
 uOeVkcjCgIYATW6/GLRVZe0l9k3cPXtclncuFHgaUcFfNETGO2W1blc
X-Developer-Key: i=aladex@gmail.com; a=ed25519;
 pk=BRFQEVGQ1X027TItMW+SIsAtbYscopzlk1EJT8Girkg=
X-Endpoint-Received: by B4 Relay for aladex@gmail.com/20261127 with
 auth_id=1663
X-Original-From: Andrei Aleksandrov <aladex@gmail.com>
Reply-To: aladex@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrei Aleksandrov <aladex@gmail.com>

The volume ring of the GSX 1000 v2 is an encoder that does not report
its direction. The device sends HID Vol+/Vol- (consumer usages 0xe9 and
0xea, report 2 on interface 5) until the volume the host writes to FU 12
matches the ring position, one event per detent. Windows answers every
event with a 2 % step on its volume scale; the device compares the
written value with 1/256 dB precision and stops asking once it matches.

On Linux these events reach the desktop as global KEY_VOLUMEUP and
KEY_VOLUMEDOWN, the desktop applies its own step size (5 % by default in
KDE), the result does not match the ring, and the device keeps
correcting: the volume oscillates or runs away. Existing workarounds
remap the keys to "reserved" in hwdb, which disables the ring.

Register an input handler that filters KEY_VOLUMEUP/KEY_VOLUMEDOWN only
from input devices whose parent is this USB device, so another keyboard
or another GSX is not affected. Each press steps the control added in the
previous patch by 2, as Windows does, and notifies user space; the
device then sees the expected value, and the ring and the display stay
in sync. The step runs in a work item because the filter is called in
atomic context and the USB write sleeps.

Tested with a GSX 1000 v2 (firmware 2.13) on PipeWire/KDE: slow and fast
turns in both directions, 0 -> 100 % by the ring, slider changes,
unplug/replug and suspend/resume (the desktop volume is restored on the
device).
usbmon shows one SET_CUR pair per detent and no reversals, as in the
Windows captures.

Link: https://github.com/Aladex/epos-gsx
Signed-off-by: Andrei Aleksandrov <aladex@gmail.com>
---
 sound/usb/mixer_quirks.c | 152 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 152 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 1fe3ef8ee2a2..5660f694d84e 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -4704,11 +4704,18 @@ static const DECLARE_TLV_DB_RANGE(snd_gsx1000_vol_tlv,
 	74, 100, TLV_DB_SCALE_ITEM(-442, 17, 0),
 );
 
+#define SND_GSX1000_RING_STEP	2	/* one ring detent, as on Windows */
+
 struct snd_gsx1000_vol {
 	struct usb_mixer_elem_list list;	/* kctl private data */
 	struct mutex lock;			/* serializes value and USB writes */
 	unsigned int value;			/* 0..SND_GSX1000_VOL_STEPS */
 	bool synced;				/* the device holds value */
+	struct work_struct ring_work;
+	atomic_t ring_delta;
+	struct input_handler ih;
+	struct input_device_id id_table[2];
+	bool ih_registered;
 };
 
 #define to_gsx1000_vol(l)	container_of(l, struct snd_gsx1000_vol, list)
@@ -4828,10 +4835,151 @@ static const struct snd_kcontrol_new snd_gsx1000_vol_control = {
 	.tlv = { .p = snd_gsx1000_vol_tlv },
 };
 
+/*
+ * The ring keeps sending Vol+/Vol- until the host volume matches the ring
+ * position, one detent per event.  Answer these requests here instead of
+ * passing them on as global volume keys, so the desktop does not apply its
+ * own step size to them and only this card is affected.
+ */
+static void snd_gsx1000_ring_work(struct work_struct *work)
+{
+	struct snd_gsx1000_vol *vol =
+		container_of(work, struct snd_gsx1000_vol, ring_work);
+	int delta = atomic_xchg(&vol->ring_delta, 0);
+	int value, changed;
+
+	if (!delta)
+		return;
+
+	CLASS(snd_usb_lock, pm)(vol->list.mixer->chip);
+	if (pm.err < 0)
+		return;
+
+	scoped_guard(mutex, &vol->lock) {
+		value = clamp_t(int, vol->value + delta * SND_GSX1000_RING_STEP,
+				0, SND_GSX1000_VOL_STEPS);
+		changed = __snd_gsx1000_vol_set(vol, value);
+	}
+	if (changed > 0)
+		snd_ctl_notify(vol->list.mixer->chip->card,
+			       SNDRV_CTL_EVENT_MASK_VALUE, &vol->list.kctl->id);
+}
+
+#if IS_REACHABLE(CONFIG_INPUT)
+static bool snd_gsx1000_ih_filter(struct input_handle *handle,
+				  unsigned int type, unsigned int code,
+				  int value)
+{
+	struct snd_gsx1000_vol *vol =
+		container_of(handle->handler, struct snd_gsx1000_vol, ih);
+
+	if (type != EV_KEY ||
+	    (code != KEY_VOLUMEUP && code != KEY_VOLUMEDOWN))
+		return false;
+
+	/* Act on presses only; swallow releases and repeats as well */
+	if (value == 1) {
+		atomic_add(code == KEY_VOLUMEUP ? 1 : -1, &vol->ring_delta);
+		schedule_work(&vol->ring_work);
+	}
+	return true;
+}
+
+static bool snd_gsx1000_ih_match(struct input_handler *handler,
+				 struct input_dev *dev)
+{
+	struct snd_gsx1000_vol *vol =
+		container_of(handler, struct snd_gsx1000_vol, ih);
+	struct usb_device *snd_dev = vol->list.mixer->chip->dev;
+	struct device *parent;
+
+	/* Only the HID interface of this very card, not an identical one */
+	for (parent = dev->dev.parent; parent; parent = parent->parent) {
+		if (parent == &snd_dev->dev)
+			return true;
+	}
+	return false;
+}
+
+static int snd_gsx1000_ih_connect(struct input_handler *handler,
+				  struct input_dev *dev,
+				  const struct input_device_id *id)
+{
+	struct input_handle *handle;
+	int err;
+
+	handle = kzalloc_obj(*handle);
+	if (!handle)
+		return -ENOMEM;
+
+	handle->dev = dev;
+	handle->handler = handler;
+	handle->name = handler->name;
+
+	err = input_register_handle(handle);
+	if (err)
+		goto err_free;
+
+	err = input_open_device(handle);
+	if (err)
+		goto err_unregister;
+
+	return 0;
+
+err_unregister:
+	input_unregister_handle(handle);
+err_free:
+	kfree(handle);
+	return err;
+}
+
+static void snd_gsx1000_ih_disconnect(struct input_handle *handle)
+{
+	input_close_device(handle);
+	input_unregister_handle(handle);
+	kfree(handle);
+}
+
+static void snd_gsx1000_ih_register(struct snd_gsx1000_vol *vol)
+{
+	struct usb_mixer_interface *mixer = vol->list.mixer;
+	struct input_device_id *id = &vol->id_table[0];
+	int err;
+
+	id->flags = INPUT_DEVICE_ID_MATCH_VENDOR | INPUT_DEVICE_ID_MATCH_PRODUCT |
+		    INPUT_DEVICE_ID_MATCH_EVBIT | INPUT_DEVICE_ID_MATCH_KEYBIT;
+	id->vendor = USB_ID_VENDOR(mixer->chip->usb_id);
+	id->product = USB_ID_PRODUCT(mixer->chip->usb_id);
+	id->evbit[BIT_WORD(EV_KEY)] = BIT_MASK(EV_KEY);
+	id->keybit[BIT_WORD(KEY_VOLUMEUP)] = BIT_MASK(KEY_VOLUMEUP);
+
+	vol->ih.filter = snd_gsx1000_ih_filter;
+	vol->ih.match = snd_gsx1000_ih_match;
+	vol->ih.connect = snd_gsx1000_ih_connect;
+	vol->ih.disconnect = snd_gsx1000_ih_disconnect;
+	vol->ih.name = "snd-usb-gsx1000-ring";
+	vol->ih.id_table = vol->id_table;
+
+	err = input_register_handler(&vol->ih);
+	if (err)
+		usb_audio_warn(mixer->chip,
+			       "GSX 1000: cannot register ring handler: %d\n", err);
+	else
+		vol->ih_registered = true;
+}
+#else
+static void snd_gsx1000_ih_register(struct snd_gsx1000_vol *vol) {}
+#endif /* IS_REACHABLE(CONFIG_INPUT) */
+
 static void snd_gsx1000_vol_free(struct snd_kcontrol *kctl)
 {
 	struct snd_gsx1000_vol *vol = to_gsx1000_vol(snd_kcontrol_chip(kctl));
 
+#if IS_REACHABLE(CONFIG_INPUT)
+	if (vol->ih_registered)
+		input_unregister_handler(&vol->ih);
+#endif
+	cancel_work_sync(&vol->ring_work);
 	mutex_destroy(&vol->lock);
 	kfree(vol);
 	kctl->private_data = NULL;
@@ -4855,6 +5003,8 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	vol->list.resume = snd_gsx1000_vol_resume;
 	vol->value = SND_GSX1000_VOL_DEFAULT;
 	mutex_init(&vol->lock);
+	INIT_WORK(&vol->ring_work, snd_gsx1000_ring_work);
+	atomic_set(&vol->ring_delta, 0);
 
 	kctl = snd_ctl_new1(&snd_gsx1000_vol_control, &vol->list);
 	if (!kctl) {
@@ -4874,6 +5024,8 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	if (err < 0)
 		usb_audio_warn(mixer->chip,
 			       "GSX 1000: cannot set initial volume: %d\n", err);
+
+	snd_gsx1000_ih_register(vol);
 	return 0;
 }
 

-- 
2.56.1


