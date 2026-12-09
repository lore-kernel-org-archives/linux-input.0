Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857980;
	b=Ea1Q8VMlfaiVaxUsiRbA30Z9PCHU4bAr4ZFXPNORerXQdkKPn8X4OX3tjR3gEQ2s+Jt8
	 ObO5DkmWLY4qAHP0fG2QBF1iQiLm0lFm3WdHPQKoM4ybKtEa5TxU38bM7bzcgGtymHqHr
	 7+ojhVoUD2uSDke+CAFhJaoBkRQCSi3T/+ucuYI8/zNWPBqyMRMWQ1IghEFT6tY8VJHcO
	 gTIWJUYwP7l+caB53nbWBJR/6W+nYEgIxxJxqThEfjbNMSVB+OJngR+6SwFyZ0yMue74P
	 h1d2x+MPoi7ViDfZFTu0c3LdZKhdDdJy4gel/g8wRSUX/LIREX6MnyVp8+vi/qL8eKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hGWSNkEgfDSd64/03VOPmZtXz+SUv1M8eg7x7vGlk78=;
	b=V/TTgIr9bJV0Tvz1otmaFCEYVhnOIvfwN0wra1uWgZgImu7FQY8kwqI2qTNya7R2J1qg
	 I28wti0P1H18dSWsAfHlYFbj9YI8WAucd+7dKZ+WgqItHIePzvGw9pSp7c0yCXVbUUw8l
	 C01ZtBwAZ1ZjsrvuDd7pN5dEtGZQGDm7NV6Y5mYIai4UulGR4L0vVzgW2fnJ43eQEcXIS
	 KVy5+ctDwyvT1KaN3E7KhH4NEcgAEwoZ2t7MPI89cHcRNKZ7l7M7PR+11Jqe4YgE0HTn+
	 vglpSy2QHtPyeNmv3Xzlg0fiwkDvLh9TfOsykBMUmBnpNIfWd8m4t4s9NQYVjFBX5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BmFOG/vM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987E1606A31A;
	Wed,  9 Dec 2026 23:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmFOG/vM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42C61F0092B;
	Wed,  9 Dec 2026 23:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857980;
	bh=hGWSNkEgfDSd64/03VOPmZtXz+SUv1M8eg7x7vGlk78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BmFOG/vMANJJo7ZcWyQyYB2m8JvMmObjVmGXtf1vSJpD43/Uj4mO1d7U0eZfjrkcN
	 AfwSAKetw1E2ZMFiUvN4csUvfbXXGU91eWFY99MH41RWe+g7ig6K0O7dv1brZgKC7v
	 zndFUG5hODf5wv9zFDlrAXsMCgwXdt0DnGPEZbOo9Qp+F6mFbFjO/nBGbl2j+G2p2m
	 EUdzeIPAtJaO5E/nbFjPf8Nu98KJtFKZwGYSr0q1q0iTTMFiwKLl9SvyUl7HH6XkOw
	 wvaQ2GcrtfG9KCHDwj4lKOdDac0tNAfBtZcUTIXb6q1KF0Z9gVAiMOM/L146d39gDQ
	 9HR0P9ba3lv1g==
Message-ID: <sashiko-outbox-259856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group
 touchscreen pins, add mode-switch pin
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
 <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 23:12:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dts: qcom: commit message falsely claims blueline uses
  touchscreen_default
--

commit 27213b4a58fd8ca2cee98ad86bc2d34d2c6b0e9c
Author: Marco Mattiolo <marco.mattiolo@hotmail.it>

arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin

This commit groups the touchscreen reset and interrupt pinctrl nodes into
touchscreen-default-state and adds the mode-switch pin on gpio136 in
sdm845-google-common.dtsi.

> Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
> pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
> switch on gpio136. Move the reset and interrupt pin configuration into a
> single touchscreen-default-state, add the switch pin to it, and use the
> grouped state on blueline.

[Severity: Low]
Should the commit message drop the reference to using the grouped state on
blueline?

This patch only modifies arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
and leaves arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts untouched;
the blueline consumer referencing touchscreen_default is added in the
follow-up commit "arm64: dts: qcom: sdm845-google: Add STM FTS touchscreen
support".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-stmfts5-v1=
0-0-e3b112c55617@ixit.cz?part=3D1
