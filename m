Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797793026;
	b=bTJpWTAN3xV0CLN9cCKWb+TupTfQEytrRbUruXrtatnFBS5VpFEqI9RKNEfLg7xoq0l8
	 PLvE6+XoApamy0kHd4zvCI8fW4vcii5Nieo1KuO3UnByHgQ6TuVpPNYb4TmejFL6LHcvv
	 pq9Aqevx2USRqSStL5v2nDga26jAHcbAiAkyg6nUOMGR/fx2eDX9N1DLOk7JcxdrlK0Ih
	 iduDDU0SVeS2Vi4WER/fruCAIQv3+B7jKPAL2e6xkAKTJkxoPmQ+5Tzl9tQP1wQU3agQw
	 eUiA2aC4/+HgXFCcIWwSMfQfT4+1OCsSCWqG0sAYZlbs5zW4p4CepVzFdnehVWaDoAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
	b=e2iJDuU9JfebRxqgRtukIwyduNlbBRziMG/1/BW7xNPbOvZ/1u55efg/nbRKIDER2pcE
	 YuduwkQVp/lOvebv+s1efDxs/iFxCqGKFGTgUIpKqbBt7diZFsVhVrm1K1Zbu8PUuf3QH
	 4zaDsoVtcgqNrbB0a9BD9N3iZBWJRx73k9DM2nvbR2q6sJ1NullS/R7z9K9U5g+GwG/QU
	 JxVO0N5aInMlN3il2xdUtGAmobjoOns4c40nqTa18co6iHZolrWniK+7UBZPAzbML2IZR
	 rtquLYsjirzokgFCWBjfa7m7OEufAHFUpHaR+1wUeHZNAAHRR7cjWpLij0hD14b3YXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qc2OrX6Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFA0606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 18:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qc2OrX6Y
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4e04eda5aso25636067b3.1
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 10:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797793025; cv=none;
        d=google.com; s=arc-20260327;
        b=qUxZGP1N9nfLkknOyUbgqhuwALjwKcP7AQN1LjEwdyvC8rg/lypwAJ3Dj9DfCD2EsL
         ic3NaLxkzfVQ1t3i5qi+RpuCGx36zzrHPQX+oo4YkI60D3wN/MKWwY+BZLXz9t58AFNX
         prohJxoNw+nVKqaUe9+Aazw6vz/I3FQEG0X6E5Eb9iptT4aXY94Sg5jqetlUv7CUkTSU
         LtrG/VxBBFu2Yk1afxz0Au4UzcjGe5jj8yJNREOaxJf3WnWL5+D2px7Paw+yf++KE1hV
         6Bg2JB2HxrHAIrqglg4gz7dyD10oO/HrPj02pKv3KRXE6SYDyQr4UOXUjErgvzRBxCdz
         FpIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
        fh=Z9YvwFT1m2kIXygZOZuwB5iLQsWoTkMMMmgjU+J0lAs=;
        b=e6T86jOlBrj/ikwqL2FX47ttLySK11onI/pE3+7/sKiFYu4ROIhVEGBkINOMNg/PGX
         TtNK5yis1fJOq48NY1H+tc/RBuiRq9Tj0f/je0EqUhnxYZrMFKP2WHUtRn8jVfW8ttJ3
         bPEUs8FBjuXlr7TJTEeAfgU6wlUrk7ZU/I9C227qFfSovoO5IvBDntWcs+0EXOHpzzWN
         brI1rFEJ2ZJV00hs9eFTnJMMuubMXL7FMAD+bRua6Mi8bk+OMXEH5/RrFD/qO5Cch0Xn
         R4FIk9A8+74qYQviWmA5CCG6l/L7yFOXCR3W7pnhQa4EZCcKNPx0r5ciMTcYsc8z7bCK
         PjUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793025; x=1798397825; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
        b=Qc2OrX6Y4bXuRXh0xzc4KwSNNKkCtONJ8BK0t2AfupzzOR9nO1ctKoRPctrRq2jtug
         Pu2YjG30hvOgyBX1i3XJSTsIl+2vvzyWpajg6PZ7g9+/CVH46M1F008zAG3MkQuDnZ9T
         xT4fo1Lo/5NSgNBgRWOQ00tXDdE8Cyu6z1LuzgJPPbP15TX/vjFmIztkojfc262ezkaV
         y6TRCo9ft/nCPLMSIldwhx60kL26hveUE9QQY8x8gtxciBUPjHKDyqtNIqz7u66qJ+kK
         HDhWl89MCZDSwqpM9g89RRiUGXPtAbW5IkRwD+Ef9GXPvpzvSC7uMzE3H4sUT9Hzb+Ll
         wE/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793025; x=1798397825;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
        b=xu4P/sQQGnTivW8eQiYSVFeZglhv9sWOwvyiKgIF9Vqa9coKuWJwMqVTot4KtdcN9d
         Q/zJGc9gLsOFUfIW9ZPaENW/8LbeDnHNmjfKscFFCZ9+Mtr1KvNOPx2+CtZ7zAZiFzP2
         nC50YdhI6DHoJxX9/i53YcUTEHcR8+a7S5xoSCaFhzMYHZdKyd6tWMVVeHaO9KowV/hB
         CMpkDsOpT2YMpgQcMsD7KGxMrrzNUqa+zxJIJAUpFf3XEggBYnTcDzmkJ/kfUDnL/3zw
         9XRbB6o+d19jF+b7RR3el/9B4U0upC+qUmsAlPAoaL4UkOkzBod4A/4ShT3PYh5Dt/uB
         R2Mg==
X-Gm-Message-State: AB4q+uHYpODQupW04ojjykX5WSiwlzkbK0xqHEvvswfWnKa62TOqgIV/
	GqsWL1d1dqN47n+a+NdDEROXE0hYFF9JHsMikAwLsBCJh3PR1Z+vjwNgeKymX33vZFLe6QZzsC5
	IcXOxvHDMluV+M8+/ddfM4hevQWJqmd4=
X-Gm-Gg: AZFdTZeE9171cZWrF3Be6zuUH2Q+UhJhhh8ecLJBwO/saMGQVM+YDo1sEU3MJ+vwBk5
	482s7bf41PRT+E+GXgSUsvBf0bu/yWJIeZISjulzkQaLOLZ2CZTSd+DDlZ1XybxWu1YtZy4M9GD
	5MsSqNSjVVMZGbYQR5HX0Equ0n+ampPoPpgFjyGe4K2sWvaPZpp2tTtKYQ1M6efN9jFXDveqkMt
	O8qYkywbv9mgInid0TuDSfmevGpPjawqoPkEUHKUwD0rJbNHoKW7GJWELrO7/RbBeF1z1v70A0y
	EhZooMg3G8W6KwYlWmhA1l6js5kAnw5nKjSpKGWLn++IX3C9BOrb0AKTnXLy0y2sPKjCdZJ3e3H
	P0QvGQxGi2DP8nDZonCvguGoJeGOe1OxuEd6Fq8AY+lJsgm0TpzMcyFe8rMmLvGo8s+6gepMdx6
	fqqRTuzLD68d2imBwF5UQjIh+TjF5AFg8gj/3YyMq6QpQ3ncCl
X-Received: by 2002:a05:690c:7107:b0:8b5:635b:4ec7 with SMTP id
 00721157ae682-8b8e33ed5abmr17999177b3.44.1797793025479; Sun, 20 Dec 2026
 10:57:05 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: naor livne <naorlivne@gmail.com>
Date: Sun, 20 Dec 2026 20:56:54 +0200
X-Gm-Features: Aa3M54pscor3r3c_w6MHgsY1kJrf0GPeRJA48DQeHvHGnntoS9cU0YJBp8I7W18
Message-ID: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
Subject: 
To: dmitry.torokhov@gmail.com, lovekeshsolanki00@gmail.com
Cc: linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

[Resending as plain text; the first copy was rejected by the list.]

Since v7.3 the touchpad on my ThinkPad T490 runs over RMI4/SMBus, and in
that mode tap-to-click misses many short taps. The T490 was switched
from PS/2 to RMI4/SMBus by:

  a961417c5ae7 ("Input: synaptics - add LEN205b entry to
  smbus_pnp_ids for ThinkPad T490")

Loading psmouse with synaptics_intertouch=0 fixes it. I have not
bisected or reverted the commit; I compared the two modes on the same
kernel (7.3.9) by reloading psmouse with that parameter.

Hardware
--------
Laptop:    ThinkPad T490, 20N20009IV (Intel), BIOS N2IET73W (1.51)
Touchpad:  Synaptics TM3471-010, PNP ID LEN205b, board id 3471,
           fw 10.32, fw id 2867793
Kernel:    7.3.9-1-MANJARO (distribution kernel)
Userspace: libinput 1.33.1, KDE Plasma 6.8.4 on Wayland

Measurements
------------
I recorded one run in each mode with "libinput record --with-libinput",
aiming for 20 light, evenly spaced taps per run:

                             RMI4/SMBus      PS/2
  short taps recorded        11              20
  contact time per tap       11-32 ms        56-103 ms
  taps seen as one frame     10 of 11        0 of 20
  libinput clicks            11              20

The table leaves out longer touches (pointer movement and one rest) and,
in the PS/2 run, one extra tap at the end, which also clicked.

In the RMI4 run the taps that did arrive were about 0.8 s apart, with
several gaps of 1.5-2.5 s where evdev reported nothing. I did not count
the taps independently, so "9 missed" is an estimate from the intended
20 and those gaps.

Every short tap that reached evdev became a click, so the loss happens
below libinput. The shorter contact times suggest the pad reports only
the end of a tap, or nothing at all.

Possible cause: doze interval
-----------------------------
Andrew Clunis describes the same symptom on a TM3471-030 (LEN2073,
ThinkPad T14 Gen 2a AMD) over RMI4/SMBus: 6 of 20 quick taps reached
the kernel, each as a single ~15 ms frame. They attribute it to the
firmware's default F01 doze settings, and report 20 of 20 taps after
setting the doze interval to 6, the value they found in Lenovo's Windows
driver for a list of pads:

  https://github.com/orospakr/thinkpad-t14-amd-touchpad
  (patches/0003-Input-synaptics-set-the-RMI4-doze-interval-...)

LEN205b is not in the list in that patch. synaptics_create_intertouch()
does not currently set power_management.doze_interval, so rmi_f01 keeps
the firmware default.

I have not tested that change on the T490, and I have not read the F01
doze registers on this pad, so this is a lead and not a confirmed cause.
Some TM3471-020 pads are reported there to work at the default settings,
so T490s with a different pad may not be affected.

Would setting doze_interval for LEN205b be acceptable? If not, could
LEN205b be dropped from smbus_pnp_ids until this is resolved?

Workaround
----------
Until this is fixed, affected T490 users can go back to the old PS/2
mode, as I have done, by creating /etc/modprobe.d/psmouse.conf with:

  options psmouse synaptics_intertouch=0

and rebooting. This works where psmouse is built as a module; if it is
built in, use psmouse.synaptics_intertouch=0 on the kernel command line.

Kernel log, RMI4/SMBus (default)
--------------------------------
psmouse serio1: synaptics: queried max coordinates: x [..5678], y [..4694]
psmouse serio1: synaptics: queried min coordinates: x [1266..], y [1162..]
psmouse serio1: synaptics: Trying to set up SMBus access
rmi4_smbus 8-002c: registering SMbus-connected sensor
rmi4_f01 rmi4-00.fn01: found RMI device, manufacturer: Synaptics,
product: TM3471-010, fw id: 2867793
rmi4_physical rmi4-00: rmi_read_register_desc: Register 10 has 0 size,
ignoring it
rmi4_physical rmi4-00: rmi_read_register_desc: Failed to parse
register 13 descriptor, ignoring it
input: Synaptics TM3471-010 as
/devices/pci0000:00/0000:00:1f.4/i2c-8/8-002c/rmi4-00/input/input15
serio: RMI4 PS/2 pass-through port at rmi4-00.fn03

Kernel log, PS/2 (psmouse.synaptics_intertouch=0)
-------------------------------------------------
psmouse serio1: synaptics: Touchpad model: 1, fw: 10.32, id: 0x1e2a1,
caps: 0xf00aa3/0x940300/0x12e800/0x500000, board id: 3471, fw id:
2867793
psmouse serio1: synaptics: serio: Synaptics pass-through port at
isa0060/serio1/input0
input: SynPS/2 Synaptics TouchPad as /devices/platform/i8042/serio1/input/input9

The measurements were analysed and this report was drafted with the
help of an AI assistant (Claude). I have manually reviewed all of the
AI's work.

#regzbot introduced: a961417c5ae7

Thanks,
Naor Livne
