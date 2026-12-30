Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619696;
	b=4bkEZrWcLKr7U1O26QRWufZcwOEoFYe1+bAx+/+pCKdji2GRn8gTp1aTR2214G8ieRwG
	 7iXgP+F/TCVTHh3i6x85LDKbW3EQfeNldejKcL6wPSJlYnsGmaaTXv4+j8k0kifboeggw
	 GIdmH5ktk0W65DkAkPIFqvR7yfc/Szn2uSGcPAegILIgGTBsWk51uC8YrJIZmhXTAVzB1
	 JyxEsAVWBBUWetfpXRQEkRsvaKxfmyVlGNshB5nYat65ngvBGoVD+Y3ryxFQqy1+IqJ17
	 4QVanhL4R+o7ACX2jKWObdmFZjzyhqyJvj2LB1XuJmWNE1vRFtWK6OxqlS8DDcAPKtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619696;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pPyR+q63T4u847vM0CWhgArWpDxwacSTbfOTxN86clU=;
	b=GOGMQGjxJmkpkKhsNyqCBE8aXE+G8xbyV+7ktbjD6BdDqyHyBDivlFmdmrtKeTyWcKeF
	 PKYf0eJpl2sPwcHPrMzjS7Ll3iPPne4b3JDOQxoJ+hNXVBGtXlCGxlPLagNgMEdvaNZMy
	 ZRDB+WaWBMtDwntcTK8aiEgl4y5kx/pEgp9ecqHrn9xMTuXQtM0Dx1p8/KVrZSY9xwV/C
	 8SQAv6C61SAHyLt7wWpjLZI+DYBv1JE47ODGUKYzQhCAwr7G2uZyU5M4x9y9haRLo1r5j
	 pkTwu4hmKJrlo/iC7GrpS8XoRTjrXlz2O8iX2AY5iUJEaijH1Bo/kRdzCZ2c5JzS8tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/9v0m3x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EE1606A68C
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/9v0m3x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619696;
	b=uZ0BxGHm/CWcik7c6dpDcgD6Hq+7ySKrwg1ogKzcVi27hYaxGHRtw+ubm22dPCBTQ0Zk
	 YhC3wIG2xlTchmP0ZI4XJr/4wg5AE6D59K4vc2uUNauimt52FzTEULTRnoDEu+D15QAwg
	 Pf7V5bryHy0NsQV0BjSYFbh9ZytOdVPkOEo+p6/p+E46w6SJXkaa2dQPChG6sVGg7KxTP
	 +v/0mo2M+v82xckHvQgPFbMfLCuB06Q8xYPgWcURkvz1IUm6wHinoG7Hh7D+ij2WydyIl
	 XqqBpDeelKjkbi2lSujqIa142+Ddy0VUxZuNnC89YI6HQTD9WXqC8QIlOgPcm9aS0mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619696;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pPyR+q63T4u847vM0CWhgArWpDxwacSTbfOTxN86clU=;
	b=gtwrpE8j1KGjx5TVlXPMQOXoIK5T/jZBqNI1+SVkA3TjlBZnF7tepoayCqTo793Cd5p4
	 CFUrD7uDDD0zS2Pr3T2mgb/UMXAeP8Hnng611GQfw6iH9v8DK8Ofr2lSy8wqMvOfpSu6R
	 QovZD59evcO+THn2NdK2nCItI/PcYb9mwNx2rbxJMnvGlctJXkbiwf3OgZZS5V8TUf/X3
	 v33S757C4T6zYS01EopxBQNAl7/mmhadKtSjEqxbXqFrgTd7hRUHcdlrAOPEDizechRE2
	 ZqmM5TiduUrFsBI31YnBntTonIu+D6GoeE/Av7/mc1v+PoHbmYRurvwFebTEsK+1Ygg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0B9B1F000DB;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619696;
	bh=pPyR+q63T4u847vM0CWhgArWpDxwacSTbfOTxN86clU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=C/9v0m3xUvgiN2lsYA8hIzf0qQxjXEPHweD/uxyW7HmaYMwJykH+ciApBgu0Wwey5
	 rPOu/dlZFpbO/hwNE9XFzw/lEK0D0ZxAEj67BswwTNyRkK1itbRaTi32TqjO5YPUhc
	 pDLeMQZztqkyfmP2+q2pshQyFBcT7dzFJb1Pw6oatifenO/iF/QYvg7roMktgepGIR
	 qRKBzzZ4u+L2YNqpp/clLWsreiume12mXcxd8O/opaR+iVMlMeXPz+OApq+C/67Z/g
	 uq7bT6uLIY5Njbr0FlrYXAwBHUpHWcSrt7vqlEekauCpF7qqoFyjjy+rzKMGCMidd0
	 Y3+PUHWKHS6Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31DCC58A47;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] Input: stmpe-keypad - fix out-of-bounds keymap
 accesses
Date: Wed, 30 Dec 2026 16:34:54 +0800
Message-Id: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAC7CNGsC/32Oyw6CMBBFf8XM2jF0kIeu/A/Doi0jVC00LRIJ4
 d+luDWuJndy7smdIbA3HOC8m8HzaILpuzXQfge6lV3DaOo1AyWUC6IThsE6xgdPTtbxWOmQyoK
 T7JikBWlYm87zzbw367X65vBSd9ZDVEVCycCovOx0G1+/pBGJaGvC0PtpWziKqPw/ZhQosKh1m
 qmcVEn5pbHSPA+6t1Aty/IB3tEoVPMAAAA=
X-Change-ID: 20261229-stmpe-keypad-keymap-287e0540372c
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-arm-kernel@lists.infradead.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 linux-stm32@st-md-mailman.stormreply.com, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619694; l=1197;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=IXeXUe/DFEEONtvCIOGzJzQVYZTuqNdJXCeBsXqIJjg=;
 b=KFOa9c9AzAgv87/NlyQ5jDIGkikbecg1vnA8z50xhtram3Dx5W0I4lBL+wSQE9TqZq1TUGDBn
 Ck70pwrI0UtC8Ep30OPBHmObI3q7O5eGNgvShBWp0gnykjUp5a6o5+G
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

The keymap of this driver has room for 8 rows, but STMPE2401 and
STMPE2403 support 12. Patch 1 sizes the keymap for 12 rows and rejects
a larger matrix. The code of patch 2 is unchanged from v1. With patch 1
it ignores only rows 12 to 14.

Patch 2 fixes a bug found with a CodeQL-based static analysis tool that
we are developing. Each case was reproduced in a userspace harness
under AddressSanitizer. Not tested on hardware. Compile-tested with
W=1.

I used an LLM to help write the harness and these patches.

Changes in v2, both from the Sashiko review:
- Patch 1 is new. v1 ignored the valid rows 8 to 11 of STMPE2401 and
  STMPE2403.
- Patch 2 has a Fixes tag.

v1: https://lore.kernel.org/all/20261229-stmpe-keypad-keymap-v1-1-7dc35b62b826@gmail.com/
---
Maoyi Xie (2):
      Input: stmpe-keypad - size the keymap for 12 rows
      Input: stmpe-keypad - ignore key data outside the keymap

 drivers/input/keyboard/stmpe-keypad.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)
---
base-commit: 295899b6fd1b6aac9399e15c3b5d8265c9282389
change-id: 20261229-stmpe-keypad-keymap-287e0540372c

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


