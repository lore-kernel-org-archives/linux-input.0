Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082545;
	b=SiBZgKPPj2GTokEfMxCvjkDQ3i9rTMoQCyD+hYh+7699G5KEHHstK101imLqzaHf+YHz
	 Do7xkowi0pavRq1qAd4QggMkHOFca7YfzgiZAkH0st1NEKkEuYtANKDVa2aGTKTKnzRm4
	 iVPILloksUgdhskL9nS3lA8ChmGUfo1HnExK+El0hIgw57nSnHBp6noAiH/wuYYPwKXnN
	 nGpTga+d2sLQGwurcALQSaeZ0hgSv1Fg1QVcZlqtXb6AxF1EeYsHkUI1nJX4YHeZf4B2m
	 4dXE2DfRM6Mu+kt4erxRDTZcfu/zo2J2czwW/C616kTntF96+RNJ+llDXehqrlnjHmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082545;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/ITS7sZjfZOeaCgY/TcWzmyLScVbgBjwZRFJK7x685I=;
	b=YLT1lSPFVWgWqSYVMLM9dNGbYaqUEjeJzq05pPZuZ2+XWIL+7GB8de9kHphMlcKYK3Kf
	 b2EOOTnC6uatVo12TXRVCtwTSvICqnYL87Db/JBnzfWOMM+1LZbQeGOBNNMy3gOdnPLAu
	 uFbGpVDB4kq6FgiJ58FpvjxmOW2TsyF8j10W1fll9Bq1JuDFQyi/5EzCoek2aQ1BVAhiH
	 qh9mN4aPLABSCaCPF8U7QnieQY+m+hJxqhD+slD7BdUX1wbmpXGcWg5WOG7KV9AecgWKe
	 iyGDUMCAmiHwskaqcU3bDapHDMsNzkSnG2zaIi29MSC6eXXQbr8Z1nG0u9Yo3sMSvMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n4YI9BP/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DB2606A31F;
	Thu, 24 Dec 2026 03:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4YI9BP/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082544;
	b=xxdPeW7dI6Kwh6NblNzQC98Kw6b2VsJ8QkJCcH8KxdhjJcqt7Ym/MCQaOLZTiL8sNB7r
	 9jFS2N2loPvN6kMf3spvCbjGzr4eogng2qqflPbBBUGy8Gq2XhJrTmxyVZFfHYWoMeXsT
	 OxGOcv70Siyl773nZHcVilmOuLe2RING4k+0PEOh7+I9C/mRrwK+9NP2yBKiSEAXvaR/Z
	 u9AtJ+kwhUV9NuOa6GV6nocXsNGVFhTNtn6iWV1/sm6BrIJkg1+FDNKfOtw5rwhw1f9t7
	 GoMnI9/AVF156GWDb7LgLS1wVUp432z5wugCe97vZThyOC6hJB/OxJwF7Ea8OK/ibeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082544;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/ITS7sZjfZOeaCgY/TcWzmyLScVbgBjwZRFJK7x685I=;
	b=eN9wsDnLY/uF3w2UFLL3TawM4d22laX+rwTSbRUPAA+LSSxzx22+B8Mcrfhg0gGfeX5/
	 MLkhtjM6RebdnREZdqDYv8dw6h97JP/wEG3T1tuA6+YWu+N5TCeCnSZWJ57LXcct4s/Ea
	 osbvWW2V424IYSE9/zXffLbBBoWameq3/scdqMpFELsoq+T+jhSTW4t/GdUbgMA2pyMxf
	 5E5wTS+3TJ5LaW5Xx86V8A6Kt0UX0kdP5id5TVTp4xPoiEe3aRuDHi6cZi1r4dnYneu7u
	 gMtfnER8Bk2zf+KO36NaarTSpe3VE/Q5vfe8yL47xlcMMe4jRkGxd9t0ZqJZKcSY+OA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B63A1F000D9;
	Thu, 24 Dec 2026 03:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082544;
	bh=/ITS7sZjfZOeaCgY/TcWzmyLScVbgBjwZRFJK7x685I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=n4YI9BP/n7NM8vxrxoG0S0zYw4doULA96YmfMgWyYiDkd2Uw/ZWcnt5K4YGeeBbA0
	 0I4IgRDFjj1VfE1+Ul2rVtgnxjVqM1r5qRPXEeqO+2wcwgaQZ2jmU25QcmBBtxE9OL
	 kN68iPC2fossJ/OdLTolaXgT6sFTWeOIyPiwu5p5Kv72GKGb2rLAdJWEHNrMZ2onl9
	 eWzHf3UYQ/KmZ07bDOLlvvNku/wePkvZvMD2HnkE6+VwrrbduI95hgOpaj18GrjoDV
	 Lc+ii636gLZtDqHHxExeEBNBbMAlsyTvgk8I/MsFYd80C2zYStjAj9lIpx16zKqlJb
	 neKfXNpEu9Cww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEE84572ED;
	Thu, 24 Dec 2026 03:22:23 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH v2 0/3] Touchscreen wakeup for the OnePlus 6 and 6T
Date: Thu, 24 Dec 2026 03:22:22 +0000
Message-Id: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPQRKCMAxFr+J0bZTGWsGV93BYtBAlOhamBcRhu
 Lstrl2+zM/LzywCeaYgzptZeBo5cOsi4HYjqsa4OwHXkQVmqKVEBKvAv1jB2zxp6OBYqFzlJ3M
 oqBZxqfN042kVXssfh8E+qOqTJSWsCQTWG1c1aZRw72jqYT2BKFOo4dC3/rPWGmWS/W0wSshAW
 q3RkjJFrS/k4lM7bkW5LMsXNONe7uIAAAA=
X-Change-ID: 20261122-b4-rmi4-wakeup-5948487a39ed
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
 Vincent Huang <vincent.huang@tw.synaptics.com>, 
 Abel Vesa <abelvesa@kernel.org>, Casey Connolly <casey.connolly@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082543; l=3322;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=trtmBuFiqdxRzumTIh74/wn0XnGvvVFVruDq5X3xXU4=;
 b=jU/dB+V3q1DcNp5GdgZ/yS6ZrEVWS1TSYTl4RzRUrdxrI2h/40gPaLEs01ftFelWMe1kK2FPJ
 ALfPghBknB6Cjb0F+PO6ZUxrdU3nUkpBLASkUgXfZ1OXywlDsZonSYz
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io

The Synaptics touchscreen on the OnePlus 6 and 6T is meant to wake the
SoC from s2idle. The I2C core and the rmi4 driver already handle
"wakeup-source", but rmi_i2c cuts the controller's supplies in system
suspend right after it arms the wake interrupt. Unpowered, the
controller cannot report a touch, and on these phones cutting the
supplies also raises the attention interrupt, which ends every s2idle
within a few seconds.

Patch 1 lets the rmi4 binding accept "wakeup-source". Patch 2 keeps the
supplies of an rmi4 I2C device that may wake the system on in system
suspend, as edt-ft5x06 does; Loic Poulain posted the same change in
2021 and it was not applied. Patch 3 sets the property in
sdm845-oneplus-common.dtsi.

Patches 1 and 2 are for the input tree and patch 3 for the Qualcomm
tree. Patch 3 needs patch 1 for dtbs_check, and should not land before
patch 2: without it, every s2idle on these phones ends at once.

Patch 2 changes the same lines of rmi_i2c_suspend() and
rmi_i2c_resume() as Roman Vivchar's reset-gpios patch and v3 of Konrad
Dybcio's drm_panel_follower series, both pending; whichever goes second
needs a small rebase. Konrad's series turns wakeup off for a touchscreen
that follows a panel. The one on these phones does not follow a panel, so
it is not affected.

Tested on a OnePlus 6T on v7.4-rc3 with all three patches. With nobody
touching the phone, "rtcwake -m freeze -s 30" slept the full 30 seconds
with no attention interrupt (8 of 8), and "-s 600" the full 10 minutes
(11 of 11); without patch 2 it came back after 3 to 4 seconds, one
attention interrupt each time (3 of 3). Tapping the dark phone woke it
18, 100 and 413 seconds into a 10 minute sleep (3 of 3). With wakeup
disabled the supplies are cut as before and it slept the full 30 seconds
(8 of 8). Not tested on the OnePlus 6. On next-20261221,
dt_binding_check, dtbs_check and a W=1 build of rmi_i2c.c add no
warnings.

---
Changes in v2:
- Patch 2: add the Fixes tag (sashiko-bot), credit Loic Poulain's 2021
  posting, drop the code comment, say that the current drawn in suspend
  was not measured, new subject
- Patch 1: the changelog says what the hardware does, not what Linux
  does with it (Rob Herring); subject "Allow wakeup-source", as recent
  changes to this binding word it
- Patch 3: wakeup-source with the common properties, before the vendor
  ones
- Move the test results from the commit messages to this letter
- Rebase on next-20261221
- Sent under my real name; v1 went out as EMCP333
- Link to v1: https://lore.kernel.org/r/20261122-b4-rmi4-wakeup-v1-0-1b662be4a9d6@enser.io

---
Erik Peterson (3):
      dt-bindings: input: syna,rmi4: Allow wakeup-source
      Input: synaptics-rmi4 - keep supplies on in suspend if wakeup is enabled
      arm64: dts: qcom: sdm845-oneplus: Mark the touchscreen as a wakeup source

 Documentation/devicetree/bindings/input/syna,rmi4.yaml |  2 ++
 arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi    |  2 ++
 drivers/input/rmi4/rmi_i2c.c                           | 17 ++++++++++-------
 3 files changed, 14 insertions(+), 7 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261122-b4-rmi4-wakeup-5948487a39ed

Best regards,
--  
Erik Peterson <emcp@enser.io>


