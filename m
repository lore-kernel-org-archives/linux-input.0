Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280947;
	b=tXcCwr35u6LUa3FGXMFDO9LhflBgWPOsSOmnIiNPNDnmeL1WtBALD7uPhC7iwc0h1OmZ
	 76SL1SMlK0Jl7B3Fj0ScUfBhltAeh98UFWcE+/13Fo+edvf5Pn7kQJAosAzhxze2MbVE9
	 DTzMCyWgh016mUydyoHvtttZfddDoA9JhCerNDGTMciC7i+P/Bl0oAusG228zMSk3q6j2
	 JNbScIupczFNCCYtA1omLIo1PtSQciuslSixAzHgw38+kQwMmEcNvj0qf0PLm8/bP/Zey
	 mSuwTHHdPX/iFMgXhGiS79+lMvdhJair7ON5gEdCVm98Si5pw8s1nXg+A7J+LqAg53A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280947;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=WtDU9yPAz1nvPynlFtCjUk7+ZSXJDi86CHI/pBPKj9g=;
	b=yuRmhU19umuo7eUnYIHqmD8+GnDEEPW0g4Fjq04pyu8jealxG+MieOUWb5diFgt1Dfmi
	 4Y+ZjiZgfocPrCY+zaaLOftYzm6FFNjtIH/16EQYztojlvCr26a6VCma7jSUCpdGCRfyl
	 L0b+XP252bux3FNcZITqd/7gvApNEK24nwwr5/8KcwAj5+MCDXZlKT27Y/nThz7/rZ82o
	 KlDhccj4q2vscWj2Ka1sOtcLuUSiT9guzoa20rF/sJ5jHeWz7vJT3HX4x9g/K7moYZbhm
	 hNn4/eq3/KEDT4cGmmWPskxlLUki19XdaiqvE17AbWpe/gf+de0p6IWSbqTlFnCr9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGsO4N2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C21F606A31D;
	Mon, 14 Dec 2026 20:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGsO4N2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A2B1F00936;
	Mon, 14 Dec 2026 20:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280946;
	bh=WtDU9yPAz1nvPynlFtCjUk7+ZSXJDi86CHI/pBPKj9g=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=MGsO4N2bUr6gdq6P727GKTw05nOQjEyXzHsCDpXtxoiDQEvMKIbvnTaE5cvw0x7ST
	 /CxS8UMlUmmbSntwWfNLr6wKPk6IMcVRkNwU5z1qk0GwKxf/psUVuBkx+rkhgLGN6w
	 eQEWxNhSJ6OiFWAm6IqoOR6yCDafTSMLLRcfx/wIoA5LeemW8hY17SzPC5mocj1x9m
	 RE+XwpbR/67ccDyfShRfKQs+w5pIdmM7i2IIzX/tL9PSV0Hq5W9b8hE0B+966s68W9
	 7Vnf1r9zRbHCsEK3I5YPGsd8TWLBQkVfs878JPaxOgeGcTtJXnry+WxbFrWlgwjsMs
	 dJBKPXIny3Ffg==
Date: Mon, 14 Dec 2026 21:42:24 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Lin Tzu Yang <rongh7426@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: multitouch: Add report ID mismatch quirk for
 Hotlotus touchscreen
In-Reply-To: <20261130062240.830426-1-rongh7426@gmail.com>
Message-ID: <085428or-o157-r106-1747-o34s4r36n2s3@xreary.bet>
References: <20261130062240.830426-1-rongh7426@gmail.com>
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

On Mon, 30 Nov 2026, Lin Tzu Yang wrote:

> The Hotlotus touchscreen (0712:0010, sold with some small HDMI displays)
> answers a GET_REPORT for its Win8 certification blob, feature report 3,
> with report ID 5 as the first byte. The rest of the buffer is the usual
> blob. The driver then logs on every probe:
> 
>   hid-multitouch 0003:0712:0010.0001: Returned feature report did not match the request
> 
> The device works otherwise. Use the quirk added for the ASUS ROG Z13
> Folio, in a Win8 class that keeps the quirks this device gets today.
> Add the class to the MT_CLS_WIN_8 checks for Confidence and haptic
> touchpads too, so it behaves like MT_CLS_WIN_8 apart from the quirk.
> 
> Tested on a Raspberry Pi 5 by rebinding the device: the message is gone,
> the quirks only gain MT_QUIRK_IGNORE_FEATURE_ID_MISMATCH and the input
> device has the same capabilities.
> 
> This patch was written with the help of an AI coding assistant (Claude).
> I tested it on hardware and reviewed the change.
> 
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

