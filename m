Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124825;
	b=snVus5QV5GAyQbUANgXBX3+g7MbzGrm+pafcS0BJiiWW9fZhaUMX1cvSRmJej8H+bTlF
	 BgS54iApMJdInjKhTogPDLmymILopaBAaErAHA8H8NvGBSIFCleoQX1VCdKhD8LzwxyN3
	 QabiCmBX9bQOswTRxoxKjuicPzLaKK0L0+XdPiKZjUK1rS3T7nk9dvSOR8MVme/KgoW9J
	 IHXRsM8237klzNKPVwJeudWIcDF4jDCeBEOMAIzkmEsn/yOFcucxbUzWhkNQx/7F/Qejw
	 0vqwhFFWXUuieu33VHlko1GRpSZsqXJ9Ib6/513wOFoyd7fsnZMBDh2aRLYbpAPJivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124825;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OHlw8McqIJNT5tvJPD4Cfa45RWPaefWW11qgnTysM+Y=;
	b=C0BooASKYrgAmaBzzVVhMSGTr4eHQXkrK0frdGD5Cs9brYM2WZ0Jv8eF+kBLhW9Hfoee
	 ki0ahOFZxvn22MMeSXGODdKlUPVpiV1FCzFN4gerpXjGRUn3Pq5JDnX4NMAglkNJAjjK1
	 vi+9tba7pwMUepiehsQC0D/J9irR1M66brxCpBIS3BLnkchqJ1pn7QKOEdbBWl22rQSvW
	 MIOqUXao2bTe7n6Gcaaq34IS1w+gDAV8EDoFmT2XG+8opEgnUPSn6GHgprAAx2gqb03Pt
	 oBDxxJdFgtOQ4/SgBUyLODmHlSurL4CWVYCs3L28+YP/PhyWk4E+CJO4WBbOwoGTIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=AJBjZBdg;
	arc=none smtp.remote-ip=31.44.14.20
Received: from forward504d.mail.yandex.net (forward504d.mail.yandex.net [31.44.14.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9B1606A32C;
	Tue,  1 Dec 2026 11:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F9B1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=AJBjZBdg
Received: from mail-nwsmtp-smtp-production-main-58 (unknown)
	by forward504d.mail.yandex.net (postfix) with ESMTPS id 2392C1003BE;
	Tue, 01 Dec 2026 14:33:34 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-58 with ESMTPSA id bWl5vi7hi4Y0-g2CQNkGl;
	Tue, 01 Dec 2026 14:33:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796124813; bh=OHlw8McqIJNT5tvJPD4Cfa45RWPaefWW11qgnTysM+Y=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=AJBjZBdglxvLnVAAtGex/vA5e8zFI39/0Qslq5e+7SmS0g7jlEi1ct7WCjU5rTi8g
	 QoPuwIr9XipB55v3Q9QgyXHbJ9jxm7TYmeTluW02wIGfI1nqJ/2RFOnEaYBYgtBmy3
	 6NIFSW681j1ggW9jgP0x9X4hhmj/16fCDSmYyo3w=
Authentication-Results: mail-nwsmtp-smtp-production-main-58; dkim=pass header.i=@yandex.ru
From: Rostislav Maksimenko <Maildeltachat1@yandex.ru>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: i8042 - add reset quirk for NEC VersaPro PC-VK22TGSCN
Date: Tue,  1 Dec 2026 14:32:37 +0300
Message-ID: <20261201113237.3150-1-Maildeltachat1@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128110810.3347-1-Maildeltachat1@yandex.ru>
References: <20261128110810.3347-1-Maildeltachat1@yandex.ru>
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

Hi Dmitry,

Thanks for taking a look. I ran the experiments you asked for. Short
version: it looks like a timing race, not a controller that needs the
0xaa selftest. Details and traces below.

> Before applying this quirk, could you help check whether the EC
> actually needs the controller selftest reset command (0xaa), or
> whether "i8042.reset" just delays initialization enough to avoid a
> boot race (for example with the EC finishing initialization or
> concurrent async ACPI EC traffic such as the battery driver)?

It is the delay, not the selftest. Two independent pieces of evidence:

1) Rebinding on a failed boot recovers both devices, and the bind
   path does not send 0xaa in default reset mode (i8042_reset !=
   ALWAYS). On a reset=0 boot where the keyboard had failed:

     echo i8042 > /sys/bus/platform/drivers/i8042/unbind
     echo i8042 > /sys/bus/platform/drivers/i8042/bind

   re-created both serio ports and both devices came back (AT
   keyboard registered, elantech touchpad re-queried and bound).
   So the controller accepts commands fine when probed later; it did
   not need 0xaa to un-wedge.

2) Pure delay without any reset also avoids the failure. Booting cold
   with "i8042.debug=1" but WITHOUT "i8042.reset" (debug only slows
   down early init via printk, it does not issue 0xaa): 10 cold boots
   (poweroff -> wait 30-60s -> power button), zero failures, same
   hardware, same cold power state.

On the battery/ACPI-traffic part of the hypothesis: in the failing
trace the AUX probe runs at ~0.586s, while ACPI battery registers
only at ~1.588s, i.e. after the probe. So concurrent battery traffic
is not the racer; it is the EC's own power-on initialization still
settling.

> Note that "i8042.probe_defer" would not distinguish the two here
> because it only defers when reading CTR fails. Instead, if you have
> an external keyboard or SSH access on a failed boot (without
> "i8042.reset"), could you test whether simply rebinding i8042 later
> recovers both devices: ... Under the default reset mode, unbinding
> does not issue the controller selftest, so if rebinding works that
> points to a timing issue rather than a permanently wedged
> controller.

Confirmed: rebinding works and recovers both devices (see 1 above),
which points to a timing issue, exactly as you predicted. The keyboard
even self-recovers without any rebind: "Failed to enable keyboard" at
1.2004s, then a burst of ACKs and a working keyboard by 1.418s. The
AUX port, however, is never created on a failing boot (only one serio
port exists at the end of the session), which matches i8042_check_aux()
giving up after a single attempt.

> Could you also share dmesg with "i8042.debug=1" from both a failing
> boot and a working "i8042.reset" boot (including the "PNP: PS/2
> Controller" line)? That will show where i8042_check_aux() fails and
> whether i8042_controller_selftest() succeeds right away or has to
> retry.

Both traces below. The PNP line is identical in the two and lists BOTH
ports, so the ACPI tables are fine and the failure is purely in probe
timing.

Failing boot (reset=0, debug=1):
  [    0.585218] i8042: PNP: PS/2 Controller [PNP0320:PS2K,PNP0f0e:PS2M] at 0x60,0x64 irq 1,12
  [    0.585326] i8042: [0] 65 <- i8042 (return)          (read CTR ok)
  [    0.586392] i8042: [0] d3 -> i8042 (command)         (AUX loopback)
  [    0.586863] i8042: [0] 5a -> i8042 (parameter)
  [    0.586870] i8042: [0]      -- i8042 (auxerr)        (loopback fails)
  [    0.587132] i8042: [0] a9 -> i8042 (command)         (AUX self-test)
  [    0.587140] i8042: [0] 69 <- i8042 (return)          (got 0x69, not 0x00)
  [    0.588675] serio: i8042 KBD port at 0x60,0x64 irq 1 (AUX port NOT created)
  [    1.200372] atkbd serio0: Failed to enable keyboard on isa0060/serio0
  [    1.418516] i8042: [208] fa <- i8042 (interrupt, 0, 1) (kbd recovers ~0.8s later)

The 0x69 returned to the AUX self-test is the same power-on scan code
this machine emits at boot ("Unknown key released ... code 0x69"),
which strongly suggests a stale byte from the not-yet-settled EC was
read as the AUX test result.

Working boot (reset=1, debug=1):
  [    0.593014] i8042: PNP: PS/2 Controller [PNP0320:PS2K,PNP0f0e:PS2M] at 0x60,0x64 irq 1,12
  [    0.593113] i8042: [0] aa -> i8042 (command)         (controller self-test)
  [    0.594307] i8042: [0] d3 -> i8042 (command)         (AUX loopback)
  [    0.597712] i8042: [1] d3 -> i8042 (command)         (retry)
  [    0.598609] i8042: [1] d3 -> i8042 (command)         (retry)
  [    0.599972] i8042: [1] d3 -> i8042 (command)         (retry)
  [    0.603168] serio: i8042 AUX port at 0x60,0x64 irq 12

So with reset the self-test is issued and the AUX loopback retries
until it passes; without reset the single AUX attempt reads the stale
0x69 and the port is abandoned.

Given all this, the reset quirk does fix it on this model. But if you
feel the correct fix is to give the AUX probe more time/retries rather
than a DMI reset quirk, I am happy to test an alternative and send a
v2.

For reference, without any parameter the failure rate is ~22 of the
last 47 recorded boots, and in every failing boot the AUX port is
missing as well.

Thanks,
