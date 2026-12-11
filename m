Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007466;
	b=J0R44LCLa4VJxY+dxHHkPWHtlve5WJsPG7XKQTaD1irwG+bCufLFwfBA9o5oY8WCd49X
	 j+dvdb8zQSkWGnz/BkW46CsLH4xvwiy5uaFKpjDLt1Xlk5jvLBAL/SEEBvRBrDWPXnhNi
	 9EfR5EBNPudGY1Vd3/RYsc0W2x+sOr/+KWO8RsTzXPXtsj8RlwUNmbbDVNnIS7GNYOBN1
	 TAXbQzuqWEFJdeTMGHNshnPPKTb+K+xeiwwWYv8vwfio9KgQqOkPGP8QTX9wu/E5fuUp7
	 7sGR4+2DDutrrIO68i2blJCDQBqQlQIQ36jq6GchU/auCW4k0nU5/EGCT79ddk0HWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007466;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=Y7IyrUMbM6R+XfKRjIoGD2W/aX9IyAsycbYv6isEtuk=;
	b=K6aKPVZXYy3U/EKCZdiepaz6joSoVzjPdIXL9R1PmSXUT8xWzlH1meTyXgLDv++93DL2
	 0FYDomwvdqf1PgKU+g8E3ubAbL0Ekwo0gfK8y+Dg0xBaoZtTJSujWgbmTBTkZNc5qhYVU
	 nZd7UXWY4FO20DI7FyQ8V0HBrbnVQRbXBDirMf0Knft+D6iG/WxOasqj+HVYGP5MBS297
	 g+UcDoFO/bmyFpbeDksm1XhebIl0+e+dTr1/EQ4rQmyNpcvjOxY9NS67fvbb3TMh/Jzhu
	 aUGtJvlEY327P6a+GNIwyM2RZHChOSIJtmBlsx/jTE+PJApWLqLvmsRTZieI3rFGsGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d05wMdRW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78667606A325;
	Fri, 11 Dec 2026 16:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d05wMdRW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FBD81F01562;
	Fri, 11 Dec 2026 16:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007466;
	bh=Y7IyrUMbM6R+XfKRjIoGD2W/aX9IyAsycbYv6isEtuk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=d05wMdRWzkpiaQUouE0flygeX1NemUuOgWN8s53lu6oSY7Cvd6S1rl+4WECWV/QIA
	 vE+og02crlFHvZEzGkDbRttEouC2y1xiDkRTEEg5kl9f1ZG3IIKjt0yYPpxZOyzbdm
	 L54T0OiLAJ89fDHLmhTEXOR4jLVg5BAFG/IaMmv2G95nMfsrK8vPoRpwS9lmKowLzL
	 J21bvQUolNvgC4ViJUSRzUhNPqjqetekPV3BegJe9pONfP5Ix5STOPxxGd2s+lF2rR
	 UJVgn1cPqMY5pzAirr0GUuZASCwh47q67mTJm1DWL2myd/tUfqVbG3tGdaFSwyXKuF
	 UOmPegYMH5b/g==
Date: Fri, 11 Dec 2026 17:44:23 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Robin Tetour <git@robtet.dev>
cc: =?ISO-8859-15?Q?Filipe_La=EDns?= <lains@riseup.net>, 
    Bastien Nocera <hadess@hadess.net>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: logitech-hidpp: Add MX Anywhere 2S over BT
In-Reply-To: <20261117-hidpp-mx-anywhere-2s-bt-v1-1-e35f46d3c668@robtet.dev>
Message-ID: <00573qo0-n9o3-s1no-r00o-4nq9rr862729@xreary.bet>
References: <20261117-hidpp-mx-anywhere-2s-bt-v1-1-e35f46d3c668@robtet.dev>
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

On Tue, 17 Nov 2026, Robin Tetour via B4 Relay wrote:

> From: Robin Tetour <git@robtet.dev>
> 
> The MX Anywhere 2S (046d:b01a) is missing from hidpp_devices[], so
> when connected over Bluetooth it is bound by hid-generic and its
> HID++ features, including high-resolution scrolling, are unavailable.
> 
> Tested by adding the ID via new_id: hid-logitech-hidpp binds and
> detects the hi-res scroll wheel.
> 
> Signed-off-by: Robin Tetour <git@robtet.dev>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

