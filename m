Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346423;
	b=nty6p7Ly7RaqV20ZlkC3wtC5Il9d16UUnsFsjK6IQCvhSyNBo7GNFXdg7Sl7w1zu6ru9
	 W2DNgqQ1chO+X4G8713fSV125yBiMbHRoikuZMUBXs+GIAUJ0moq4y9oIi4PvYPQIcLgJ
	 ulWvR8Exq80IqeEIeAtWuappDK6NKzf8gSfGR6PnPlSzWBmLe/mZjgfXpkhsKVT6n17bl
	 EMCF5O/HPEyiBE5hbLYIFNBMDH5e/qU6aTZAIYQnGslNs0VhlmJyN9GgcWOpo3g12KmsH
	 0NoXrzkvPv1Z4xjyD91MUVD6hZWsKTCCtBDapF1dsxz9/tN1dBH9ZCqUqnvdlBG+WKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
	b=RGi4Ryw/E+4EezEWq7jGuHaNivuu+IMIPH0G42PgL7LSyzVC8EWLC9bgE1Uua5AEZ4BN
	 UxYKk7gVemqEEAHyU/jIUe6ANYMkS8rpNmxFj25CYAslcd/xZ93PanGycFgtRIQPD7+kK
	 vXgpcuHEJGFXnauYkfGJYEyO360jFXTwXI1GBUeobRfzcy7CKv8niN3PNmGwB0SAulx/H
	 5KFqvpnHUHT9qH6tGNf0EWlClaHGTZ3LZ0xsn+Q8PW1+xiHlHO2XK9kQU1ucJ/xD0F9HI
	 QMV4bKfR0/HRwNv7YzEMJV/AvjdsrF7pH0KeOKsf7ql/tCjPqaMtlEV4cdFtcURLlow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=O8sEwUbp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31F2606A33D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31F2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=O8sEwUbp
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b2069b8551so8279781fa.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 06:53:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346421; cv=none;
        d=google.com; s=arc-20260327;
        b=AkBXOeGAFNyghX/WNYaXWqLTpCUPfbT9sw+uQ0J0VG75NsoQoylIQI65Y5GBaMJUTq
         zoZMXFlVSgu74cXt9IFbsM3BdDBc2FzT/POzrI5SjKSdq97HSnar5enM5Gn2WVi+psOo
         keNYqOiUfxv6FT1c4VlOtZ4q7chpggtjF5YLrGEwxG2582pYy7PIt07m7uMGPdrNOMJ0
         2/H7p72jmtKlTwxnWQr/9z8RhGt0FeBUTHh53sMe+bbivJsNnZbhxHP5XvbSOtF2kw/S
         KlDn5ryEPzpgez33nxweth/DBSx+oSr23so9o8xntIUjq9G+D0tWtIQGr1fqQh6pNPq9
         KfYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        fh=TNdMSehPZaJeW8Cxy15pqdYRMiUbRBVXJvItIm5Tazg=;
        b=NUHHmSu1si6kIkXYpGsD2enk+79jpb1YF3mTpSE5dMcudmiJXY2iaaag2SXG3+6L5h
         uKvxLz2Zecuwnrg5tJAvg+slPvYT/lk29xuH/BeRCGJgIv/EsK9Wwr9gX8/Rb/OjToAA
         DfAEmZmi2jZ+zJuKQJGL8juomDoaY+eha5CAzOL25sTmugnvdgg3KbdHXr1vXM91K/pe
         YKpTWricV47qFgO2AOw+IrDn1EvlktCrfQNKID/3foo+7gKhppZgYLWs1V2ZeuRvJs4Y
         8V4Yt5kVK1K4/iwFJF3Gfabo6uopidAeQsCeh0/XvVxOGB9RYNeboGa7glEyldEVPWM7
         5Sag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797346421; x=1797951221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        b=O8sEwUbphvk4/2OIz2V3m3JQXdD4wWlSUzo+LUqRhTuZeOeo6HxeIZj111byYttelo
         FI/N0i5zlYoD96fPNEUAo7xsVgo5BRUSo1dHRpynz+384ARSZDGmF7nphjjy0FCMFz+U
         e2Tpa7Xe+1IzNSXMFGHesYw95PRe1x50Sv7SN9tN9IXAUXM3Z+Eq4PH6qZvLmpz/3dAp
         /z48SivXryPhJ78j9pVzlgqlrOmaRBcSu81w8M4rP29DnuVORbdlSSd+JT5h9QD+K8KK
         UYT4RUNC0E/Cydf+qXrIGQrQ8VotyXFj+lxVwHj0CFpr5VcFRby/dfbPCLcjC4kqojrn
         bxLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346421; x=1797951221;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oA/w3dtKIXGu9GqhZUXRqpGAJEQV3SXWGGgg+fC1G8Q=;
        b=RMPXgKXfhpKGPDteMmFQZ6+m9+me7p0tgfHhXE1aXk0k01hJkBo8PP5OAp+kHnZJn9
         xIk4nTKwwYDhwy25+yxVplL+Q6qzIyCa7n29j3WAh0YajTazbfA+I4s+EQuNe2p1IxN2
         Ggxt3Di00azPCJRnMzYewSlMAkMQiQNB4y54SSsV1ytshSG0XWYjCNPMzqd+3jCkNUAb
         cWtFiz1b9b1KIkNIRnhbCWRV6ge3OwIG1R1FPL1jOd7+fB6V9PL4ETESkhcZ3UJ/es5A
         Kz77y/FnX/4btXjqOSRF24huO7rajUfGLh6VQGKHgw/5pwlG/TIsRw2ZltI02hOeMxx3
         hTzw==
X-Forwarded-Encrypted: i=1; AL+hErGG9xTAfANkvRlUMen2aV+md28+sqz89dXzhpducArLAUBtF2QVaXQ+WGk97fTx9mHQN6pFPj32bIQqGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEg7sJfUMpTQxHoU6PmsDIwNSW0O//2OCKElLgOeB79ni8o1WA
	eCqQo33r4NVyt/jMDYkB202BB/7jL+q4H/CnMUxEBqQ8wn6QtEamBE9L1YUSLftxEbd3Tw+npSZ
	MqK6cYXQYOX38uyEADtlilDR3121QVOIrJOJyS52jlg==
X-Gm-Gg: AZFdTZfjB3h66vBHm9Ljjvq3PboMc9dyIJy82enTvXE+N1065mHxYxVXGHS+FpQK7Gr
	irlT55YnNMxgYk2KaEsiMNOkXE1+QfgCW5GKbRqs49uZEX66Pc1d3RQPTssS5O4G2M+2sIa7Mg0
	B8u0AzIoPYZRkLKmKllYCCQNT8dkqNUzrK/mK7hicD94CEn9uY0JzICqsYFT9CjjkoW2gupWpPH
	2VS8KHSLTHV8ubja/q5M9vnxgPID1Fx59ZBxYabLHJNDpDhYh6121nWMbWWmRbAw2tuZLbd3xDu
	WUDvmLfKhBdLPUSPgpUdidurtpVm6eJGMPJpGDBxY+zVA4ndEI3wy3ZbvhwF06LbCH4CBXufMol
	3WtsgbtNxM+stGmzaNvr/cLZ2IGtdMXPcCFhYYdskA4RTn7nznj2Rfpt6LCNp/Dyeaj6LxzBSWE
	JqUQY=
X-Received: by 2002:a05:651c:1594:b0:3ac:fe79:5a6f with SMTP id
 38308e7fff4ca-3b871de8f8fmr9365591fa.3.1797346420427; Tue, 15 Dec 2026
 06:53:40 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zixun LI <admin@hifiphile.com>
Date: Tue, 15 Dec 2026 15:53:29 +0100
X-Gm-Features: Aa3M54qvjaFDBknjeAnRlWGu0iAmoIdY90I_Oi6Dvvndwj1eKR_VfCmjTTkpxzU
Message-ID: <CA+GyqeZdUb0DVrXG5EA_A7kEK49f2jf8emX3tv4oyR6SPF3RPQ@mail.gmail.com>
Subject: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

With CONFIG_INPUT_LEDS and CONFIG_LEDS_TRIGGERS enabled, kbd_start()
sets the lock LEDs of every keyboard to the lock state of the
foreground VT, not only the LEDs of the keyboard it is called for. The
input core calls it when a keyboard is opened, when it is uninhibited,
and when a process that grabbed it (EVIOCGRAB) releases it. So
connecting any keyboard, or ending a grab on any keyboard, rewrites the
LEDs of all the others.

This breaks the LEDs under a Wayland compositor. The compositor owns
the VT and drives the LEDs itself from its own keyboard state, which
usually differs from the VT's: NumLock is OFF on the VT by default but
often ON in the session. When kbd_start() runs, the other keyboards'
LEDs switch to the VT state, and the compositor does not write them
again because its own state has not changed. Those keyboards then show
NumLock OFF while NumLock is ON. Users press NumLock to "fix" the LED,
and that turns NumLock OFF. This happens often in practice: remote desktop
tools create a uinput keyboard per connection, and barcode scanner
applications grab and release their scanner.

Reproduced on Debian 13, kernel 6.12.121+deb13-amd64
(CONFIG_INPUT_LEDS=y, CONFIG_LEDS_TRIGGERS=y; every input*::numlock LED
has [kbd-numlock] as its active trigger), with KDE Plasma 6.3 (KWin,
Wayland). I have not run mainline; I read the code involved in
mainline 741be8d29b7e (after v7.4-rc7), and it is unchanged.

Reproduction 1: grab release, no compositor needed
--------------------------------------------------

Needs read/write access to two keyboards' event nodes (root or the
input group), python3-evdev, and the VT holding NumLock on:

  import evdev, fcntl, os, struct
  EVIOCGRAB = 0x40044590
  a, b = "/dev/input/eventA", "/dev/input/eventB"   # two keyboards
  def numl(p):
      return evdev.ecodes.LED_NUML in evdev.InputDevice(p).leds()
  def ev(t, c, v):
      return struct.pack("llHHi", 0, 0, t, c, v)
  fd = os.open(a, os.O_WRONLY)       # switch A's NumLock LED off
  os.write(fd, ev(17, 0, 0) + ev(0, 0, 0))   # EV_LED/LED_NUML, SYN
  print("A after writing off:", numl(a))
  d = evdev.InputDevice(b)           # grab and release B
  fcntl.ioctl(d.fd, EVIOCGRAB, 1)
  fcntl.ioctl(d.fd, EVIOCGRAB, 0)
  print("A after a grab release on B:", numl(a))

Output, with A a USB keyboard and B a uinput keyboard: A's LED stays
off (it stayed off for a second in another run) until B's grab is
released, and then follows the VT state:

  A after writing off: False
  A after a grab release on B: True

Same result with B a USB barcode scanner (HID keyboard), the case that
applications grabbing a scanner hit. Taking the grab leaves A's LED
alone; releasing it resets A's LED.

Reproduction 2: connecting a keyboard, under Wayland
----------------------------------------------------

1. Log in to a Wayland session whose compositor sets the keyboard LEDs
   (KWin here), with NumLock on in the session. The session's VT keeps
   the default NumLock off.

2. Connect another keyboard, or re-authorize one:

     # echo 0 > /sys/bus/usb/devices/<port>/authorized
     # echo 1 > /sys/bus/usb/devices/<port>/authorized

3. Read the LEDs:

     # grep . /sys/class/leds/input*::numlock/brightness

   The keyboard that appeared has NumLock lit (the compositor sets it).
   Every other keyboard's NumLock LED is off, while NumLock is on.

4. Switch NumLock on in the VTs (setleds -D +num < /dev/ttyN) and
   repeat step 2: every LED stays lit.

Output. The scanner is a USB HID keyboard and the RustDesk keyboard a
uinput device. The Logitech LED was already off from an earlier event:

  VT NumLock off, before:
    Newland Auto-ID DM13 USB KBW: 0
    Logitech USB Keyboard: 0
    RustDesk UInput Keyboard: 1
  after re-authorizing the scanner:
    Logitech USB Keyboard: 0
    RustDesk UInput Keyboard: 0
    Newland Auto-ID DM13 USB KBW: 1
  VT NumLock on (setleds -D +num), after re-authorizing the scanner:
    Logitech USB Keyboard: 1
    RustDesk UInput Keyboard: 1
    Newland Auto-ID DM13 USB KBW: 1

Analysis
--------

kbd_start() is the kbd handler's ->start(), which include/linux/input.h
describes as called "when device is open and ready to process events,
and also when device is uninhibited or when a process that "grabbed" a
device releases it". Its own comment speaks of one keyboard:

  /*
   * Start keyboard handler on the new keyboard by refreshing LED state to
   * match the rest of the system.
   */
  static void kbd_start(struct input_handle *handle)
  {
          tasklet_disable(&keyboard_tasklet);

          if (ledstate != -1U)
                  kbd_update_leds_helper(handle, &ledstate);

          tasklet_enable(&keyboard_tasklet);
  }

Without LED triggers, kbd_update_leds_helper() injects EV_LED into that
one handle. With CONFIG_INPUT_LEDS and CONFIG_LEDS_TRIGGERS, since
commit 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED
states"), it ignores the handle and fires the triggers:

  static int kbd_update_leds_helper(struct input_handle *handle, void *data)
  {
          unsigned int led_state = *(unsigned int *)data;

          if (test_bit(EV_LED, handle->dev->evbit))
                  kbd_propagate_led_state(~led_state, led_state);

          return 0;
  }

kbd_propagate_led_state(~state, state) treats every LED as changed and
calls led_trigger_event() on each kbd-* trigger. input-leds binds those
triggers to the LEDs of every keyboard by default, so the refresh meant
for one keyboard reaches all of them.

The compositor cannot easily correct it either: KWin, for one, writes
the LED state to a keyboard that appears and leaves the others alone,
since its own state has not changed.

Possible directions
-------------------

The refresh is still needed for the one keyboard: after a grab is
released, its LEDs may have missed trigger updates made during the
grab. Two ways to keep it to that keyboard:

- Inject EV_LED into the handle only, as the build without triggers
  does. Simple, but it also overrides an LED that the user has moved to
  another trigger, or to none, through sysfs.

- Refresh only those LEDs of the handle's device that are still
  attached to a kbd-* trigger. This respects sysfs choices, but
  kbd_start() would need to reach the device's LED class devices.

Workarounds until then:

- Give the VTs the session's lock state: setleds -D +num < /dev/ttyN
  for each VT. Tested here; every LED stays in step.

- Detach the triggers: echo none > /sys/class/leds/inputN::numlock/trigger.
  Not tested. From led-triggers.c, removing a trigger also switches the
  LED off, so it stays off until the compositor next writes it.

Thanks,
Zixun LI
