Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135206;
	b=OQnwUTOa4kJNcHU0IDyq2++HAJEMj2g7iZaUoretbplj6PZTqauYXEsc3mc/w2CB7sm2
	 GSJY8rO03cuJJ+R4MQvArwkg0S1V5p8WF/8EVX6tGLMC9du7+s+mJZgcl+I8VM9uiDhB7
	 DKIgNNZWGC8J/ScuzBaAIF/j4nfYnFiTvTaCg+NETW4b4XFbz0blxN8pHJ3lt4ZhThvC9
	 lnleft9n1oO17v4mLisVipVHAxEJe29ELfzK1OibsdfL1Zv9NyJm2ZAj/2eBvtcAsmzQB
	 TLv6JcThv3WxIvt8XAiq4XOVStOeEOu3A8tBJYYVkd6tQ54Xbsfcnuk/eqYs2qCIlSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135206;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RS+I4XRrxQKslE2lSMf0pw50i749qhTc+vU81xmkzeQ=;
	b=ngszirtoXCw8nVXiZrDECzpuM9MLR7eSeZorA9PuM6yb/+RMd/a9tI7aBvEmBM5WLstF
	 +jCLMVFBvOG6h7p50AenhUCXY4HVyzD2nObObDN8A1Be/MSKOoYyfYao/LwBxEd4q02Y5
	 dAjbpKVPJprxkndv7ITfMg8b9WbKBSkJOQrJnCHeLcWmGXYFTGYOpu0nZLfw4yqPgfF4u
	 n/Xi4y5Vb24dpeU5n9CVU1NdVemLejYgfPnZSMoVSdgRAr+UpTcRCRnLLtFEyioa/NjVQ
	 fh3Ks/wkTfarlvvDhAySmDguM2b5dEZUmn1fHkJ/5svnlTcXsgeUwNh0KDBiuzi6XTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAz7FFiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79FC606A31A;
	Tue,  1 Dec 2026 14:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAz7FFiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA51E1F000C1;
	Tue,  1 Dec 2026 14:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135205;
	bh=RS+I4XRrxQKslE2lSMf0pw50i749qhTc+vU81xmkzeQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iAz7FFiHiYQJKsgSdEvo1usO+4KM/HU8HLaRUXsUqeMP2tspJC2GZ0xEilNR+mOOs
	 npAmHPH2/GJ4NLwfl5aivTkkv+m8v7ISjRdUiVM8DpyUxf5ZSEg1ut65e940wmmbbM
	 NcGeQP8UefvU1ehOxjahOhmHukJk/2cbyaY+0IF4xmrTOWggMfhOlSqppR/scbuabx
	 ZRlTjfai53EbqdYCWxmtkt4QIQUIQJ/joCS1d+EjvWt+qQyHJm1WejPYaeNS/NE2RZ
	 ivxvv+oVHh/ffiy3kiOqK8mr7TuqUbNnUUrEkUfnjr1b5Alqx69pwKdI0RO74rYktB
	 FHT2xzTfE5rpg==
From: Benjamin Tissoires <bentiss@kernel.org>
To: linux-input@vger.kernel.org, jikos@kernel.org, 
 Archie Pusaka <apusaka@google.com>
Cc: lains@riseup.net, hadess@hadess.net, linux-kernel@vger.kernel.org
In-Reply-To: <20261027061258.3900768-1-apusaka@google.com>
References: <20261027061258.3900768-1-apusaka@google.com>
Subject: Re: [PATCH] HID: logitech-hidpp: connect Bluetooth devices before
 HID++ handshake
Message-Id: <179613520043.328104.10914032548380142157.b4-ty@b4>
Date: Tue, 01 Dec 2026 15:26:40 +0100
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796135204; l=422;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=K9IHYE9k6rkjBZlQm3y9tAiU71QKRyz626XcgOfoGa0=;
 b=bnhcmSYzRUwgRkqvNj2cKGf91w883oaC07zxOqNk3tak0dAFP/FE2hDSZkvBqYQwdUOTDDeZu
 +z7BqiFNhm+AXbbvWHJA8jWpT5k1AW93MiPMexwJU7eOZK69g+oNzNR
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

On Tue, 27 Oct 2026 06:12:58 +0000, Archie Pusaka wrote:
> HID: logitech-hidpp: connect Bluetooth devices before HID++ handshake

Applied to https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git (for-7.5/logitech), thanks!

[1/1] HID: logitech-hidpp: connect Bluetooth devices before HID++ handshake
      https://git.kernel.org/hid/hid/c/9224fec32ad6

Cheers,
-- 
Benjamin Tissoires <bentiss@kernel.org>

