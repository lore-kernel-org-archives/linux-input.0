Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127644;
	b=jrX3MZzYlWBw+l2TYue2LAJvcZkv7/CWChuQW2rIJh9mO/rNq7707xAcRXFICcF0NYdI
	 kKtTyKDfiKaqYdDOtOgH1vrjlHBgRf8iizfY7uZsJtPBdBxZ8q5GWLRRMUYWtcz64w7Jp
	 ldesEwKZ8EQTAAzmXxiY9ksackx6MGfPHqQIqaxCLVWQdQudz2hYidm2vfcpX3yYnrSL1
	 U3Ys8gMHWs3ljd5ZygkW/onuzBeh3i3sbd7IIAy0krJ5LP2PYMJUfqk1Q5iyTlm6Y6Jzz
	 lDT0Hw7j29Hc4zRjIOwn/kuUunLiPVIRvOgdwy1pr/tEsnq7hrt/kG+tNF5GToFhrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127644;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=j8TYi43rT6JPNymKyjgPneZMlokB8TLBXgL/62duUjo=;
	b=0iv9oqRK4OTSAGCFfCZo4m4P63ibWysShWtnJo2iWKyCwMccukcAezC3OTrHPpg3Ecz6
	 oPbPxGPqlggq32hwBUyERbOhLxjd0Vb8J+E7AT/qscKBJ1qP4goz9yhzDw+WIoNo9mHip
	 97rZ1C6Ca8CS2t0gD3kSAT+4ObuP3eWbFaX2zoOldIXiUCpin3WfcLpJICZqFUXzU2g5j
	 3vjqZzT4WDHfelKMg2Jh4Nx8JQ6KMfTyo4fBTkzerru+Msoo+4QqVL3jmFXKl4utFmxKh
	 XBtE6w0zmicErTWuUKiIx6W93o558wEE069nsEoeW+mw8JERNDiCOH3mJwdGfLNk4Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfFn8tUg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EB5606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 12:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfFn8tUg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06191F000C1;
	Tue,  1 Dec 2026 12:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127644;
	bh=j8TYi43rT6JPNymKyjgPneZMlokB8TLBXgL/62duUjo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=KfFn8tUg8z7/ou+4Dkl2ePWF2qXpKQ1xAQp4ajUmZuV0HS4E2ef11qf2MWSppmQp5
	 TcU9c2/DobUItCquRb1iVrB3Ij55ofaNOa90/tZzbKMSU1kKu8xArvU5mALlrWmA2n
	 pzgNqixxMUbFWEBdsTMlhh7GGNM0DfCO81CcYybH4DDFCUaJhJRs5LxAAPWyD9AAuN
	 lpFvsxaEII4X04IQJB7GOfW8ah0m78XMvlSiW82qlXDxMnwCsi8H2BYIOnbwcZUJ/o
	 y9doOue6RivX+NecohLu96Jrmm82/c2Aa/fa9x9FJM6I2rsihIvqrYNirPvTxf4Bar
	 XH986RZTdM+hw==
Date: Tue, 1 Dec 2026 13:20:41 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Juan Parrado <jparrado.1817@gmail.com>
cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com, 
    Juan Parrado <jparrado1817@gmail.com>
Subject: Re: [PATCH] HID: dragonrise - fix button count and report descriptor
 for PID 0x0011
In-Reply-To: <20261109213027.25501-1-jparrado1817@gmail.com>
Message-ID: <q3q9102s-65r9-3706-243q-358rpr6468q4@xreary.bet>
References: <CAFkAFXpOOSEiGEMqGjJp2yTf82LSRkUykYg9Uit3Q0fO0R4Tfg@mail.gmail.com> <20261109213027.25501-1-jparrado1817@gmail.com>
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

On Mon, 9 Nov 2026, Juan Parrado wrote:

> Some variants of DragonRise Inc. gamepads (PID 0x0011) report 12 buttons
> instead of the restricted 10 defined in the static fixup descriptor,
> causing physical buttons mapped to bits 6 and 7 of byte 6 to be ignored
> by the kernel.
> 
> Expand the button Report Count and Usage Maximum to 0x0C (12) and adjust
> the trailing constant padding accordingly so all physical buttons
> are correctly reported to input/evtest.
> 
> Tested on physical hardware with the Retro-bit Legacy16 (12-button pad)
> and the Retro-bit Mega Drive 8-button Arcade USB (10-button pad).
> 
> Signed-off-by: Juan Parrado <jparrado.1817@gmail.com>

Applied to hid.git#for-7.4/upstream-fixes, thanks.

-- 
Jiri Kosina
SUSE Labs

