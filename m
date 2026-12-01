Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126253;
	b=med2fj+GlqoWJQW5E2lvkBqy1hzfOdnWsRXd6nBm+l8MvjgHDHTKSBP3WrSkTfazhCyw
	 bMYp6oi9RFxjWbodBEIqtxZ3VJrjKnLW5K5gJq1j3ZjguYU2MUV87Qv5xl2blttB5pwTm
	 tiz/aLpzRadndB+Y9OPQUEN5GfkzuveuSSb9P5hLbevOwJwUXDXhuTuOVsYCTLFCgLwBt
	 K47IScdJivHZC8y7locySSsrnaRB5r67itIDDsRC5wfcfHrsGuEz4vgz9X0aNnNeaZhGh
	 kdRaMOJbVY5/pSzB19oD8SlVh+fsL7QuwwTE00RyKOKWjOAVQ26MdbeqXrCP21ryCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126253;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=MD+odqhHNMmf9jy0HHj7IFv362dfmrixbRFs97bkD3c=;
	b=ZTf+OCnNuRCWiJROcygqgNVURjuTfdgQTKJGpLT7W7Xxv7EzzhmGcFbNNQKCJMFIm0X1
	 UmDdJtnprEHt3izC14BY02rpE4+52KGHWrF2bslua1FaJBLJj1bxPZOsDSaK+Zp552w75
	 Fy8sZ6TD+8p/9iGbb4Z2HOiaXTfRIU7QdLRhqmzC6kSiSZFn8exbJbgVDiS52pkfQC2E4
	 t1vPcIeA8nd8gW3VDPfMNu9svLFgQcGq21seP0y9c5EnyRcV4N5uhKQY9u7j8RQvlTMiv
	 vZZCmkpzFuz77SEeumB250rLDyD2gG2+7ra8pVl57f2ztHNf7VMabkI2npHnPJsiCqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZQe6IJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DED606A31A;
	Tue,  1 Dec 2026 11:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZQe6IJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CD91F00893;
	Tue,  1 Dec 2026 11:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126252;
	bh=MD+odqhHNMmf9jy0HHj7IFv362dfmrixbRFs97bkD3c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=lZQe6IJTLfb1mqu11Ns838Y/yXMFHcCZXkVW9DucIDu+pH/mA46m6yquX9u5b7JJB
	 5Yb1ao7RHYXvybiNG7N7p5Z0uX/X/n2PcXRcpJYS1nRqO+zfdV1fPTkTtO1Ty4n2y3
	 IT+7mIUXjBhKJlA43fRrM1CTZJE+40F7mGtyerozIWcnmecD4DEOMULoW5Jc9aKljs
	 j8j//NTE+BGyWrczqhdO4elD1CBsVu1iWqnpNOThMp2SnTepC2QiEQAZ6oP6jFfDKS
	 BdlM30QsnQ1Fq8ukR9Mrl4asSdYU4kIUBJE/2QcvqA/pGN/ttJJY+BrekIWc9HurI8
	 89yJuiYPsArkg==
Date: Tue, 1 Dec 2026 12:57:29 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Sofia Schneider <sofia@schn.dev>
cc: bentiss@kernel.org, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6] HID: hp: Add support for HyperX headset devices
In-Reply-To: <20261022211357.223232-1-sofia@schn.dev>
Message-ID: <s37380p8-320s-n77o-1p00-o80p900s19rq@xreary.bet>
References: <20261022211357.223232-1-sofia@schn.dev>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 22 Oct 2026, Sofia Schneider wrote:

> Introduce a HID driver for HyperX Cloud III Wireless headsets,
> supporting battery reporting and connection status.
> 
> Tested with a HyperX Cloud III Wireless only, for lack of
> other testable devices.
> 
> Signed-off-by: Sofia Schneider <sofia@schn.dev>

Applied to hid.git#for-7.5/hp, thanks.

-- 
Jiri Kosina
SUSE Labs

