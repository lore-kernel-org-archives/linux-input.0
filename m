Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132578;
	b=piA5xsd/zdgtDsL3hcp53z9I+dnfzpLYLDY5xlI9+E1MsSk2hcRqo3DgKLy7nzSIG9nH
	 JmqzcbTKlsqOXT3mL67B7ODTg3pA+lbi70K5eWese1wH4DqRv0KIOd/f67grqLb1hCERZ
	 x19C5OuI9LqxLzslSqkpxEsv2rMss0QjSQJhTh4m6YcT1TEdSXWOur2P5+oryq18ZU8dc
	 X2nsEXlzNVf99P15tSpTAJkDPcchfFTXyaSej+1Gs+TXhp7JVxImLNLkWYox8CySJPql4
	 wAEQb9U1LkJve8ddgr3Akujdg8tic+OVcPRBkE42lFIWw3/jDivE7x3nNzj+f8bfpSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132578;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NTKjibojXF+IWgm1eavuOWqEx/I8OdgvBT7Y1/GUS8I=;
	b=BeLY+gfCSH6gPmwqAXmYPhgKfwMo2IgpiEBXrz65uKrLPPnIrEXYXgUkxDHAOWECM2ad
	 lAq2PPFiNYwoSraRvOgx5hpWEEvTuSb72d8edfOS7KuNAT6t+J0SJ1w74BeBoW0haiB2h
	 72wKxwYz9q77mxnQOvyC/Yh2O/2O2C3w92QOpkuhQniBqmpYevJjSytSh2XXJfiatHbO8
	 vHrHUbvLiiVwiJEhzs8G0DC6IEZbaR+s0hkoG5B9K0ZGaXWjhmn27b49R72qo+/Qm726E
	 Yn3dZBoIgx9KiQIWYgjHQZNuWecECuGFL9fes764KbEDSTZOMeJbiRBFtInLVA9Dvhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="emJJ0O/T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9384C606A31A;
	Thu, 24 Dec 2026 17:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emJJ0O/T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798132578;
	b=JhIR1DLYfY5dV6py+iT1rcl3YWo69OkiARnO92zBG5UbpMObLdr24H+eSCIJz6+1AWvi
	 trsS6WdfIrmx5mwQPT+1UGUGKsDG/cFHKO0kNvvvxp4QHQZFU6OHGIG2xAe5pkYtyFSyM
	 cLn+2MkxC8PlJZT2zP0F0raJ+SoBAV6EzdZE5BpmfMfytY7acRSw8bX6t1VSm14H18wPT
	 TfOalYYymPfVTHvas7cNO6wlE6WL4xBbDy1YvEa9IgQhRNhDcu9KSb257B2/o3U942aMs
	 eJKeAuqr1qZpugYZHLRtzrqISj1ofFhMriUEpZJs1FvbLLFKgAilKAySUD7LYoXuVSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132578;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NTKjibojXF+IWgm1eavuOWqEx/I8OdgvBT7Y1/GUS8I=;
	b=3EzkWLjBuilMbP+jjkfPR8lYVTSn/zrwX2EmxdjcFrlayzJQ6EPLOvaNe/5mdi9yLnx8
	 d6HczzCTTbdrGn17FFrQn+7K1pasEdWE0TqIuj3Ceb1n86C3Uj8xF9Olaa6ar1bBNC7UR
	 IL9POVHfkVrWQSdCtfKUqLr14CA2dpk4y3UYXPlwSWhiqEV1+foGCK6Wp6azyRd/RnbZt
	 SCUP7pX0iksDUqrfTkzxLxRDrZ6ZaMFRhT3Cl9WqRJw/Pr6LednB3UWRLGO3p1FebJI3n
	 H4Xq3nbH15oSU103ZzqX+buBc5BXAZK9mn3A5yWotAcZoyX/MyWZRhWootOT22Ub8DA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BB801F000D9;
	Thu, 24 Dec 2026 17:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132578;
	bh=NTKjibojXF+IWgm1eavuOWqEx/I8OdgvBT7Y1/GUS8I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=emJJ0O/TfRffDaMBOlu0URDATv1ZADKKD7EP9RC7gz3CbEvzTU7HCnUwjVSN1nTFo
	 yZ+0kLTpPCGhhwORQpWUGRI/hpBYJTOGXBBrtdX7TponuIFiCbHHU1NT922K5AH9Cu
	 dlHFuDHjrBAmZAdLWtMG53n+M+/FCaA/y4itCtJkkJ274jHqL12wdKQoKLHR2I9h9z
	 SfbbBti13Maf2a8u4dEfqM6tSIhsAmWVr67yvt/AM14IPPn4mfPPzFQopW4SXvpG9Z
	 Xkuc3vbELsMHttqKw7eeHtOTgPugUBy42ugtvDVcSMa3M84+OWua+V+KZHkha3xoBU
	 OoVtCDskLYjww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDEB75762B;
	Thu, 24 Dec 2026 17:16:16 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Subject: [PATCH v2 0/5] Input: s6sy761 - add support for ST FTS1BA90A
Date: Thu, 24 Dec 2026 18:16:14 +0100
Message-Id: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7Zi2IlBX3sOwGPojkyiYDiEQw
 t2tXMDle8n3vg0kJA4Ct2KDFGYWHocM5lSA62l4BmSfGYwyldaqwa5EqWStK41xEt2RVYSGnC2
 pbnwwV8jTTwqRlyP7aDP3LNOY1uNl1j/7JzhrVGit7S4uUmyMv/vFv4lfZ+eg3ff9C7RicpC5A
 AAA
X-Change-ID: 20261108-b4-s6sy761-fts1ba90a-2ac94a78de25
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Andi Shyti <andi@etezian.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, 
 Lukas Timmermann <foss@timmermann.space>, 
 Nizat Mikayilli <nacht@dxdmail.cc>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798132576; l=1858;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=NKMHT64cHxTzHnJgIp8fFWqqtQA9doSBDd65S/DK4Fg=;
 b=fUXUMEImFIr3bcw69eACD+WYE2zda4e282xK55GOVOax0l+jGMR6qPwsqlC7MlX2TP1+t2ACu
 SGxAkBWi1XrBtj4O5jUAbBKVR1pbdvh4Qa7kaooYRrOoepNQmPE5QSS
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc

The ST FTS1BA90A in the Samsung Galaxy Tab S9 Wi-Fi speaks the S6SY761
protocol, so this series adds it to s6sy761. Patches 1 and 2 are
standalone fixes. The touchscreen node for the tablet will be sent
separately.

I tested it on the tablet, including unbind/bind, and suspend and resume
with pm_test. VDD never goes off there, so a cold power-on is untested. I
don't have a device with an S6SY761, so for that chip it is only
compile-tested.

The firmware in the Galaxy Tab A 10.1 (SM-T510) uses 8-byte events and is
not supported yet.

This conflicts with "Input: s6sy761 - add SPI support for the S6SY791" by
Lukas Timmermann, which splits the driver and changes the same binding. I
can rebase if that goes in first.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
Changes in v2:
- Wait for the boot complete event before the reset (Paul Menzel)
- Patch 5: name the scan mode bytes, reword the message
- Pick up Acked-by tag
- Rebase on input/next
- Link to v1: https://lore.kernel.org/r/20261108-b4-s6sy761-fts1ba90a-v1-0-999b3cfaf82d@dxdmail.cc

---
Nizat Mikayilli (5):
      Input: s6sy761 - apply the touchscreen inversion and swap properties
      Input: s6sy761 - check the multitouch axis ranges
      dt-bindings: input: samsung,s6sy761: Add ST FTS1BA90A
      Input: s6sy761 - move chip differences into per-chip data
      Input: s6sy761 - add support for ST FTS1BA90A

 .../input/touchscreen/samsung,s6sy761.yaml         |   6 +-
 drivers/input/touchscreen/Kconfig                  |   3 +-
 drivers/input/touchscreen/s6sy761.c                | 204 ++++++++++++++++-----
 3 files changed, 169 insertions(+), 44 deletions(-)
---
base-commit: a64dae82a55e429f1d6ffa57bd15aefab98f7ff4
change-id: 20261108-b4-s6sy761-fts1ba90a-2ac94a78de25

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


