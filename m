Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422402;
	b=jGkzexyL3wa12PKO+SNHo+Drx1cri6twM6Or7P7RzvyTOq5rUbU4t5GjET2WCnblUm9W
	 9gAN9i9fIHQwCMNL1GSBMsPe0wBL2bQCPy2XBtRDD66kCHy6gKdb781C3OS9m+9sqxAIn
	 N+tKC/p05HtY2TeuBqYF4dtQjqRHSkrY0x62+YXNC6NIODmkU6vjtzAnYXVCVnzWwxHL8
	 8/N59C5PP96goQhTr/lMbdwuGfXFnoMDAkFtwylt2QdDyPbIvvgzoC7huj1SFh4etK4i9
	 crDq9E9UvSmxJGjn471PYCwAdgj88ydsArF1V1YQuurpVzgM5jNb4l5XNuYGCF2/qYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422402;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=k7X7hT42cB8L65eBqEAY26xMDkVabUSatX4n16vbZwY=;
	b=US+bLpN26i/Mqnia2YmQj2bYAJSZbGR2I2BeoM1i5QR6uNhw6LdaikHjd8ifkZaFRU1/
	 OQSeyDCYa3R8/wJs6g3g+y/TmpyvrOrCXPCWobyD69EeIpLEghNM7uYLluZWIDqJThTky
	 gpZ+NAKuyuh/jGa7bX81bI7zce7oM619rsQukLo7Joe0jgCUrZBt3oQmNMOLg+bBL6saC
	 dXEi/CC+QPLsRcMnzSp/vgEDxxvN/sBCCIBlZBNcULZa2EWWKEhk0n/xJavNnJ16jVaVn
	 JYCIYbhqVfoROk857HyWHFo/lNMMRGd7tn0pXEgJ8j7LsHYLhZWl87Z14cKzMQjYBtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhkbCOG0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5577606A322;
	Fri,  4 Dec 2026 22:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhkbCOG0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422402;
	b=3r1TSMg4jPzejMkipqdJo2aFQYzRH43o/lPGihVlSDWa4I6nGQ2ZChok8VmKidq+503n
	 AfywtVUVEqV9Rv0ykK0SDNjKhqpJLbZffYkv3Q2UQtsqQ8bLwfYZiJ6h97KJX8NomqKjZ
	 zrrpNRreszKOC8KXCRBN0miztomZmwfeg/Axau+QtTfdHa2FU8uqEuL8zUp4gUYKaPEQz
	 t9jUGPysEkSHom/kPTJgj+e4t+B69Ypyg7UHeRyIPvzxZYF7OulssSY27yqwp+Iy35Pzw
	 nA9pcknzKmbWYEEG53BmVVoKNYzfmoDmazf/Ob5p9D/ZO7P1mYuiSdNlxgVoIjV6weQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422402;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=k7X7hT42cB8L65eBqEAY26xMDkVabUSatX4n16vbZwY=;
	b=iNJOqm6iNwLKImySnFgjb6l4abDFSCjCkTISTwGfE0vG/Fm7LHgHEJEuGjBfO4Kh1ELw
	 1DkT3ykSnyb7XQBBfADhX7A0ofvZNTloxJE0c+6+wZi1JfgsPtaJGOIj+ueT5yjeMkFQM
	 tymCalAAwrakFGtpOogmNv1fnnX7biPTAZQuFEufQ714f0FTcLmH8Smx09ToaiH8LbMPN
	 oM2hyY4ewKx8tJHZ06CUUyPOhtrXTpiBFeGO8feC1JLyW7C3xGKjqpvWODQAqNV0g8kwM
	 sCmtfJ/KSZl6gid3xR3mE735iCMe+pQbKcnDa0Un576J1XnYxABEu415aBsU0T8bQPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C97221F0093B;
	Fri,  4 Dec 2026 22:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422402;
	bh=k7X7hT42cB8L65eBqEAY26xMDkVabUSatX4n16vbZwY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XhkbCOG0bJldKcGCtlIOr7pz67pIFaClX469G8ZFOXJcj1CUgtNU32wv6fxi8qkB6
	 ErjaIkrzlK3ixgue3urqvz8GxtoPVFiezkXLA/ChIBBG3hr1SD/YbUDpdDQJYlqJBr
	 S7Ec9tO5Ej8EMpbd7qJmrmBYm7FKSH5Pn9YmcQAKaa6u42jDEoO29Iu6hhao5aeUp/
	 QRyvAClCEGWVgYCR0NMMxpNOTKdSO9t5SwzQgrG+vRsG8hKOWNyKyCQKMaESCTBI9c
	 ljt21PvyPskKmhrxJy4lIIGcbcAPRbAQWoD0IMtl9QrxEFiCuU37w2lW/eewF6qX5X
	 B9k0SjxNB7zqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D3315007B;
	Fri,  4 Dec 2026 22:13:21 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Subject: [PATCH 0/5] Introduce Samsung S6SY761 (Google Pixel 3 XL)
 touchscreen.
Date: Fri, 04 Dec 2026 23:13:11 +0100
Message-Id: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWduElsrCqxhj6jilw6I1M4WYE
 O5O0eVb/L+BkjAp3LoNhFZWLrnBXjrAFPJEht/N4Ho3Wtd7g1JUU6iYnrUsmBSFKJvRhyH4axx
 ctNDij1Dk7298f/yty2smrOcN9v0AhqRngnoAAAA=
X-Change-ID: 20261204-crosshatch_touchscreen-64a3a45f32f1
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1512;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=BOLtCBr/h1PfctcbGFZp2JB2YzsgxOwwsZ1GsMEIxrU=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrEzr+fHnWdKCO9Ptt/uU8lFDtKdRzu6/QzbvNo
 UoQ/gVPA32JAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCaxM6/gAKCRBzj5cqntfF
 x2XJD/40EKdISkYMU53LZPT95Vmzo2KrZGtQ0iJPYVj+NhvM/cFz/OkosSIc3f5PL+ysLWjZwLe
 3BEcpnL0bzqf+XgY1WX4izhAKzD+KlkqpVpAoRfpo8NAuY+DXLVdA83Q+ccYwvRlZ1M9DJNRRAs
 xqRtwI+XunRtviB1kVOd19R3eDQtnJRSQw1LIrP/6ZsTYlZRF7CIkflk5AYMs32ZK1plhY4z920
 2EBQoNrMm+4WTP1JzBKch9cyFl/WhJjy+5yfLHpYc0WWwgJsOfB0VxHs+1pJcxKKSTJjFFqDoVK
 d/DO1L9qYu+2TeM+4rUW0ikSrXnDP27QQvlbMbW+syAQ0RWFtSbkMWMGYMZ9kQyfeSXBBno4pal
 Fsv1e94mbqFSoYqx4K7iQaTl1xTSPmBRMCniN6C1p7BPImryLDyGLUAmf4xW2NLUDEadGeMI0jG
 JahKDtADXMLugCp1YtXSzSLZ/WQH3KGNNem1MtfV6tVdFZv+YqS8DUIlBfXoLlRQBB3eRZ+g7av
 qZbJ4Qgju0ypxgFeDSvAJX3U0peRwASCoEURBYZdqwkrsjmqw83c8KlTVRrEhH8X6gBByoPCkVu
 Loh+bsLdrf1HsJL9VDJk0mJ9QakuTNmC60xFfSvfCBqsO8bvIfq0CAQawmBvNlyerWQpi9sCpWU
 xhwrY6uPNosUnvg==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com

Includes refactoring of the existing S6SY761 driver to support
reset and mode-switch pins. S6SY761 driver is already used by
the Galaxy S9 (Korea version, sdm845-samsung-starqltechn) and
a few others.

Patch 4 includes touchscreen support for blueline (Google Pixel 3).

Applied and built on top of sdm845-next-20261120, successfully tested
on the relevant Google Pixel 3 XL (google-crosshatch) device.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
Marco Mattiolo (5):
      dt-bindings: input: touchscreen: samsung,s6sy761: Introduce reset and mode-switch GPIOs
      Input: s6sy761 - Add optional reset GPIO support
      Input: s6sy761 - Add mode-switch support
      arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin
      arm64: dts: qcom: sdm845-google-crosshatch: Add touchscreen support

 .../input/touchscreen/samsung,s6sy761.yaml         | 10 +++++++
 .../arm64/boot/dts/qcom/sdm845-google-blueline.dts | 19 ++++++++++++-
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 31 ++++++++++++++--------
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     | 23 +++++++++++++---
 drivers/input/touchscreen/s6sy761.c                | 22 +++++++++++++++
 5 files changed, 90 insertions(+), 15 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261204-crosshatch_touchscreen-64a3a45f32f1

Best regards,
--  
Marco Mattiolo <marco.mattiolo@runbox.com>


