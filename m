Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795978513;
	b=4qJ9FhZv2sh3TpmRf8Jbh7mpTP0SaBpx5rhVud2QCA3LqqOIZwGpL403YeBMVu26lATN
	 aS9ox486QRSJVQf/hcRFDCYfcfhqzwl9SIJeZ+n2R7lOY9xkdy5HB/pwRQcA1TbarOTZ8
	 NHZC0vb7Z7iXEv+cRO+cXHAqzZWyKIi61D5ESHDb5h2BNXPnLELN2MeLlH+DFcYmGMFaS
	 2XqZr4jzfLBWlO4hAr3/16XXDLSYM/EP2b3aJaZ+Z9T3ZcFLZtvO4xlLYzQRwvhVeEQey
	 KU7cKDBpjy3TyBk3JZDrsY+EVXSIMEV9KV+PQFjq6AQOw+FaJNJnNU5jwRHib9d1mmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978513;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ItEWD2OZozCLBHJX7Mvoht0SaU68GdFZqWEBsIt8e28=;
	b=KKuk2fV1RHex3FJKwOjE3GoL+sjI6SO4ShtuIPdcmH/d2tGkCD3ScErm6g5yGlcbOBm2
	 7dPw02JmiuL5Gn502TazYhzNZKtUJP98ITWwbEoIpgNRUCFutkeZZc23CNyHb0CNIrfz8
	 PbKrobbkqj1BHbIfPpcgqzdKB58JJDI3vllbL7+zK9JAkjIpwiMj3mvp7/OdYJiIHFZBh
	 qfaEJ8yAOippjQModdPANEYlCV40eTWvi8dNdfCm+TqKNF0EyJupuABT9LhjYjbAspu4f
	 RrEH/+q3cQ5Ba63ByANRsuVaScAe8W2zdatFbWuUqRCig2CAHQuXbhFp+/pwnBFmTug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaAs13Tw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AFD606A31C;
	Sun, 29 Nov 2026 18:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaAs13Tw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795978512;
	b=ExqyoHt/gNgrXHss1HMFemd8/rDvMyQRMdCjbPytroglitdo3OiPLkDigeHlzJufUp6z
	 9RHY/qt4bn95ZN+hx8PXf3nNWjVJLbnzDwnWTYLKFcnygu7yvymxSrp7vEltfw2woXs02
	 tcm/X275OTJ9XN0D4vxWvcIhWlkKZQcMJ6MTGU7cVNt8ab8sYPQFJYQfwurxl/D7hC84D
	 yGOpAixf54t666Yut3SU6Lhm468Umd0ZmanksEV8sGJwplUApcvF8gcwSCuibR+BdFgN8
	 IeHH+vHQUMYBfJl0gQRResqmOT11ijp2gU7pANvagBDBYHGnzg8VWvYeDIfJuL36XGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795978512;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ItEWD2OZozCLBHJX7Mvoht0SaU68GdFZqWEBsIt8e28=;
	b=EyQj29a1/7EdJblpzxsr+/s/g+9SaQy6aSjNdBHQa8QeRPPtizMrM1j8Q41Tq3QvlFV4
	 j9PBChe5KF4dWHxJZLFRxprREQEGQcRPxXTFTo4B+rQjbl5N8DK5bGmsZuUlzx7qsLhNk
	 txDGWGcqkwuS4cW3TPRbtE/B2OISNtlnitsbpfdeUU7zFdHAbevlClA/1S7MEwNgIx9Qj
	 xUk9dmne6ehOyNv/7iOMJyJuEfvJ+0t6hj8LJcerV7Ydu3zknm6k5z2x8xCnoKtFOF4Pf
	 DvXSoFjQ3uk1AsiBntZ+R2cgG91NLHifMxxXBB6H7UoKwrUQxwO2eHrRfrIpFn8n/Zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF5DB1F000C1;
	Sun, 29 Nov 2026 18:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978512;
	bh=ItEWD2OZozCLBHJX7Mvoht0SaU68GdFZqWEBsIt8e28=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VaAs13TwZx195D4o9ezSpI3qU6GO9F3B5fL2sOYPALvm0aiwmXPwv5+98r7Qbbxy/
	 RIWAoutjistVlPEdxiqNrN3/bK+Y2zsxjscTAL2tTjd7UuoQsfB2op8/CXYmYbwgFF
	 3+WbWI58I6HP5GZM93cO+CNCCUa52T4TCONt/A13UT0rn1AQsoNXsHN+DUwO4nCj7m
	 p8f1hrnj2x4vVTSEROnAv4DVgxsHwUtoKOLF+b7vXk6XU0Q7CWdzW5Z+xuWyTLSMub
	 xKE82+lxx8PCUAwW4SDqGY81EgNOp4IO7VfbeFR9CRgqbd21D+QbOzvNgoEyZehgHd
	 9GnGDuFnpkpiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 202414E565;
	Sun, 29 Nov 2026 18:55:02 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Subject: [PATCH RFC 0/2] Input: Maxim MAX11936 touchscreen (NVIDIA Tegra
 Note 7)
Date: Sun, 29 Nov 2026 19:54:47 +0100
Message-Id: <20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBAAf6Xs2YVsxAa9Cn5Ar+Ihxo1doQ+yi
 RRK/92oxxmYWUE5CSucmhUSv0VlGivQroHQ+/HJKI/KYI1tiazBMmtO7AfMUwk9Dn4hOu5bpOi
 M8y7SgQhqPSeOsvzOV+guZ7j9pZb7i0P+PmHbPqZKF8aAAAAA
X-Change-ID: 20261120-upstream-touch-max11936-1f707a7f1511
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Henrik Rydberg <rydberg@bitmath.org>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, linux-input@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795978495; l=6290;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=Pim5M0Q4dt2PWyeSbIDLyq0c/vFgM837ONgpyX1frTc=;
 b=xnJ4FfPK9q853iA8X69tAUVOZCbtLGI+gr5pSYYbr/e6lwa9pISVYFICxP1nFDm0tP+0HgTE9
 w0W4bq0nk/yCCqj1+NTa4FLL7v0i3dvvgIiFzuUBcaPnMUeL/RTOqsH
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de

The NVIDIA Tegra Note 7 is a tablet with a Tegra 4 (T114); it came in two
production board revisions, P1640 and P1988. Its touchscreen has a Maxim
MAX11936 controller on SPI. Four names belong to this setup; below each
is used in one role only:

- SmartTouch: Maxim's name for the controller family;
- DirectTouch: NVIDIA's name for touch processing on the SoC;
- touch_fusion: the closed vendor daemon on Android that did that
  processing;
- maxim_sti: NVIDIA's Android kernel driver that passed the frames to
  touch_fusion and its touches on to the input layer.

The controller does not compute touches. It delivers raw frames, 224 per
second, which touch_fusion turned into touches; without the daemon there
is no touch on this tablet. This RFC finds the touches in the kernel.
There is no daemon, no netlink and no firmware file: the controller runs
from its own flash, which the driver never writes, and the two tables it
needs before scanning are generated from a few constants. The start and
idle sequences were taken from recordings of touch_fusion running on
mainline; nothing was decompiled. Patch 2 has the details and the
numbers.

Questions:

1. The main question: is evaluating raw frames in the kernel acceptable
   for an input driver, or should this be a userspace program feeding
   uinput (a daemon again, but an open one)?

   The evaluation is about 500 lines of integer code (max11936-algo.c).
   While the controller scans, the interrupt thread takes 14 to 15 % of
   one CPU (measured). Of that, the evaluation is about 3 % (0.14 ms per
   frame, as timed by the driver); the rest is reading the frames over
   SPI, which a userspace variant needs as well. After 10 s without a
   contact the controller goes into its idle mode and the driver sees
   nothing until the next touch. Over 12 minutes with a few touches the
   interrupt thread averaged 1 % of one CPU.

   Part of the evaluation are a few rules: it tells pen from finger
   (MT_TOOL_PEN) by the size and strength of a contact in its first
   frames, keeps a contact that vanished for 3 frames, and takes two
   contacts closer than 48 pixels as one. Are such rules fine in an input
   driver?

   The question came up in 2014 for DirectTouch in "Touch processing on
   host CPU" [1]. Dmitry, you advised thinking long and hard before doing
   the processing in userspace [2]: it either goes back into the kernel
   through uinput with added latency, or needs device-specific drivers
   again in X, Wayland, Chrome and Android. Alan Cox suggested that basic
   processing might be better in the kernel, providing it can be simple
   enough, and that the raw data would otherwise belong in IIO [3]. As far
   as I can see, no driver came out of that thread.

2. The panel and tuning data (lines, drive code, thresholds, mapping to
   the screen, the pen rule) are match data of the compatible, not DT
   properties. The matrix geometry (40 x 24) is fixed for this tablet: I
   know of no other production device with this controller (the Nexus 9
   shipped with a Synaptics controller; Maxim parts appear only on its
   early prototypes). Is match data the right place? Patch 1 has the
   questions on the binding itself.

3. Slots come from input_mt_assign_slots(). A new contact is not reported
   before its tool is decided (up to 6 frames), so the core sees its slot
   as free; a small helper (max11936_slots_match()) moves such contacts
   back to the slot they had in the previous frame. Is that acceptable
   next to input_mt_assign_slots(), or is there a better way to hold back
   a contact for a few frames?

4. There is no debugfs in this version. For tuning another panel a dump
   of the last raw and decoded frame helped a lot. Would that rather be a
   V4L2 touch device, as atmel_mxt_ts and rmi4 F54 do for their raw data,
   or should it stay out of tree?

Testing: on a Tegra Note 7 (P1640) with avdd at 3.0 V, the driver built as
a module for v7.4-rc3 with the board's device tree; the series is based on
input next. Patch 2 lists what was tested. Not tested: system suspend, pen
and finger on the screen at the same time, the power-off after a fault,
and a long run (the longest stretch of continuous scanning was 70 s).
Svyatoslav Ryhel tested the out-of-tree predecessor of this driver on his
P1988 in early November: touch and pen worked.

avdd needs to be 3.0 V: at 2.85 V the controller flagged about 11 % of
the frames as bad (status bit 0x04) and the driver dropped them; at
3.0 V it was 24 of about 60000, all during pen strokes. NVIDIA's board
file uses 3.0 to 3.3 V, and Svyatoslav's board series [4] sets it to
3.0 V.

The device tree node is not part of this series. Svyatoslav posted the
board support for the Tegra Note 7 as a work-in-progress series [4],
which does not have the touchscreen node yet.

[1] https://lore.kernel.org/all/5440F282.8040306@itdev.co.uk/
[2] https://lore.kernel.org/all/20141017171756.GA22238@dtor-ws/
[3] https://lore.kernel.org/all/20141021132229.37a1197c@alan.etchedpixels.co.uk/
[4] https://lore.kernel.org/all/20261122201407.23742-1-clamor95@gmail.com/

Tool use (see Documentation/process/generated-content.rst): Claude Code
(Anthropic) wrote the code and the analysis of the recorded traffic,
and an independent review by another Claude Code session went over the
driver before this posting; I reviewed it, ran the tests on the device
and take responsibility for it.

---
Patrick Fischer (2):
      dt-bindings: input: touchscreen: Add Maxim MAX11936
      Input: add Maxim MAX11936 touchscreen driver

 .../bindings/input/touchscreen/maxim,max11936.yaml |   73 ++
 drivers/input/touchscreen/Kconfig                  |   14 +
 drivers/input/touchscreen/Makefile                 |    2 +
 drivers/input/touchscreen/max11936-algo.c          |  508 +++++++++
 drivers/input/touchscreen/max11936-core.c          | 1155 ++++++++++++++++++++
 drivers/input/touchscreen/max11936.h               |  141 +++
 6 files changed, 1893 insertions(+)
---
base-commit: 0d4a5266e498ac7c25511cb1fa40d5f3c0a600bc
change-id: 20261120-upstream-touch-max11936-1f707a7f1511

Best regards,
--  
Patrick Fischer <admin@tsv-stahl-riesa.de>


