Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098144;
	b=bM4GxtEPWT6sT7TjfZGsMXWC6YvWrrenaVYZbgrP5+Gv5pikr4/V5KEh021npzhqKkBY
	 D7S2iRJ5NHGttWIOXwTD6ctTcJMlrAXoS3JYD3uMbTB1T+8Afvev3bqIBMWybzR31SvVP
	 16LIOGL/KLLDW0VDehLT112NSHLyAY29TO1pAlmlWRfixF/S5MuqKZZq90ARzi8uy1cWi
	 svXeMkAUbvnCLlN4lCcbqZTiw9CUwdfMolAWi/axDQBoPz8y33wmTr9wgC/goYOP4UPRp
	 LLoyEU1qIiLpf9yO49LDFgWQhYzYScw/oDMOqbMaS+2jdvOHiVLTKk/lZPGayLHJkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098144;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=33emhFyhesJ9mzMVBffxnc2b54RnyHdiwUga2k90BDs=;
	b=OsxUhBjCF11s7nhMiFbp5+4aqrOOFFnuyw6uo1XwwGQEW2C3bvvcgXispZTV7Q49GBoC
	 UHABdAUA0l1mqkND+Np8jQKFvgy1xxAbyPEy35LzW14Pire/tMltsC3YzV7UQZN8ahjw5
	 9iqLHH/10BOAU8vzOJ8Wz3qY1zV/ag+xuqo6vn6Qn6P+PwOwIknqLzJO3YpflAYzGreSx
	 OE6vQ/TrO7L8ZmW2Fi35E1gq/pSHgffZDZwETTvaUhbBfIhfbaGqhE+wLHzVKWzcbEOC6
	 8aTbncqP+pzfpzyaJ+F/5QktmngCtj+dcnz+XxOspmLx2bdr4vphDN/QaFswSZLTvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=rBpuNTjE;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=TndLXUlD;
	arc=none smtp.remote-ip=23.251.234.51
Received: from e234-51.smtp-out.ap-northeast-1.amazonses.com (e234-51.smtp-out.ap-northeast-1.amazonses.com [23.251.234.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63045606A31A;
	Tue,  1 Dec 2026 04:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63045606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=rBpuNTjE;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=TndLXUlD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098143;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Mti1V+B/5eUAoNMHqyZDvAYwoUGg2k8f4WpafpgLo2k=;
	b=rBpuNTjE+FytMz5GJY4IP9QloOIsUrVscSILtOXBEgXiTIy0K5gVdB2PZ9EYGXg9
	0719RgRdva1x//yiGEGzB6F+C10UdBKNepP5rkouS3L7nKHROrzTJOtoRDmDoZ2779Z
	mZb0HYlR4aeNoiuA75HEXagVBQk3Q/T2k3xfHJ1Q=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098143;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Mti1V+B/5eUAoNMHqyZDvAYwoUGg2k8f4WpafpgLo2k=;
	b=TndLXUlDdaGsw6faqG+S32mhS7uXX+BCuTex6K0yagO4tGnA1R+cZUTTyBPtStgz
	RQc0iM/SuvKUw3M99LoBYJUdQgP9T/Xivl4K3VWB7HcEESzOXowpdtuW0UXJS2p0SsG
	pFDvnIJ2e7ZcG01kGudJs4CI/KG2W8JcjLhPJX2c=
In-Reply-To:
 <010601a1ad274a9c-ca2fc8f5-d3fb-435d-8572-c0d3eb701649-000000@ap-northeast-1.amazonses.com>
References:
 <010601a1ad274a9c-ca2fc8f5-d3fb-435d-8572-c0d3eb701649-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Jingyuan Liang <jingyliang@chromium.org>
Cc: jikos@kernel.org, bentiss@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	daleyo@gmail.com, broonie@kernel.org, u.kleine-koenig@baylibre.com, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Subject: [RFC PATCH v4 0/5] HID: spi-hid: add quad-SPI support for
 Romulus13
Message-ID: <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 04:09:02 +0000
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
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.51

Hi Jingyuan, Dale,

This updates the quad-SPI RFC on top of for-7.5/spi-hid=
 at b0515d0016cb
and the two reset-GPIO fixes [2]. Patch 1 now reserves the=
 full five-byte
read approval before RX, rounded to ARCH_DMA_MINALIGN. It =
uses the same
offset for the allocation and the bounds check.

This fixes the TX/RX overlap reported by Sashiko [1] when DMA alignment
is two or four. Eight through 256 byte alignments, including the SL7's
128-byte layout, retain their previous layout. Patches 2-5 carry the same
changes as v3, adjusted for the corrected allocation context. Patch 4
carries Conor Dooley's Ack for the binding.

Validation: W=3D1 ARM64 =
core/ACPI/OF module build; actual allocator and
single-lane/quad transport =
tests under ASan/UBSan at alignments 2, 4, 8,
16, 32, 64, 128 and 256. The =
v3 code fails the new small-alignment checks.
The 18 positive/negative =
common-binding checks also pass. The reset and
protocol code is unchanged =
from the previously tested version.
Hardware evidence remains the tested =
downstream SL7 stack with the
separate GENI/GPI controller and board =
changes; no new hardware test is
claimed for this reroll.

[1] https://lore.kernel.org/all/sashiko-outbox-199924@kernel.org/
[2] https://lore.kernel.org/all/010601a1ad16c6ff-c0275058-3f89-4341-81eb-ca=
26372f8d70-000000@ap-northeast-1.amazonses.com/

Jizhou Tong (5):
  HID: spi-hid: isolate DMA transfers from protocol buffers
  HID: spi-hid: add spi-mem quad-SPI transfers
  HID: spi-hid: assemble =
bounded fragmented input reports
  dt-bindings: input: hid-over-spi: add =
the Surface Laptop 7 touchpad
  HID: spi-hid: support the Romulus13 QSPI =
touchpad

 .../bindings/input/hid-over-spi.yaml          |  40 ++++
 drivers/hid/spi-hid/Kconfig                   |   2 +-
 drivers/hid/spi-hid/spi-hid-acpi.c            |  26 +--
 drivers/hid/spi-hid/spi-hid-core.c            | 184 +++++++++++++++---
 drivers/hid/spi-hid/spi-hid-core.h            |   8 +
 drivers/hid/spi-hid/spi-hid-of.c              |  44 +++--
 drivers/hid/spi-hid/spi-hid.h                 |   8 +-
 7 files changed, 250 insertions(+), 62 deletions(-)


base-commit: b0515d0016cbd3c8922e635f87178b77ba1c977c
prerequisite-patch-id: 24df0c559e4b401af9acd4bc7bad99dd4b4724d4
prerequisite-patch-id: 3163173e775b674a9f6b8b5f683e0a522e2ea4a0
