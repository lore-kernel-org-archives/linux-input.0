Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124798;
	b=gR5dumMFRJ7dINSYBLH1XvUbjKmZWmlPLXYDvWfjNp4S/fx4xq5XdSYNamXcn8oDmCD2
	 aiG/x9yAhDD51xRWZZkN5JfWU8u2XpmPHQt7nI431fA3zSYckxrvuMYGDt2y4vRs0NAkh
	 uT5LXS0Q5XRrAZ9Ba7uofpx3sScbJgUp8rLxXxfgRK4aZcm/NAq4FTkrLTdGCCcIciE+N
	 BM+YupLaf6CZDSqIac8c1+prPAD4ZGR4pTrhgIIJy6D3qps/YmF6x90LKoaRRiJ+pPio8
	 c0YTsxsBs2WkC9BIT1LqMu6DK+A53w4dRdX+fXd+4UZpD7YrGf5qPSOCyBqMP7vxC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124798;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=dFj5AMKX0O/O7Cw19mFzwSRwpoR8mGBVI9PJ7UOeydc=;
	b=yhcEYRT708J3z8k39nHZ8BfzERiaqvnmB/5y01Ne+o7bymUEZW5LB3fywneIzKd19RKa
	 q8T56C1lztKuiVFygsELhC7oLowVEJqyzE9XMWeLtUswbAzpjPZW4QI9/3jgWgJUOMBhe
	 toNoZ/DUYYf0bJmoMX0YhxwDaV6ijd3GibHC/fQiTgTNz2aTJb+QdXA1NN1YDo2+EcVsn
	 m+jeJ2GXiXhg2B2Iox4Evts60JyC7JNxfnP7HL/RCYmENf72QsmkrUo5J9lTRMZGysSEG
	 3s6YOccbuJ1Ubw4pe1Q4MgU8UkwCqOPW8J/nFH0+7KweQsEzSDZj/aaOeeom1xurrhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOZr8ElI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A236B606A31A;
	Tue,  1 Dec 2026 11:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOZr8ElI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626251F00897;
	Tue,  1 Dec 2026 11:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124798;
	bh=dFj5AMKX0O/O7Cw19mFzwSRwpoR8mGBVI9PJ7UOeydc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AOZr8ElIQFj2QBw1tIPNjfkNYF+MVUMIP7lL1KgUK5pB6cPhOKjeLKxs/aCZjNIha
	 PIgL721yTC1jJute5LuE+mIP2Led1Rijw++wkYhS75n1ZT+L+DRWcfdNgp/iytPz95
	 ZATFw8zGcvvRQXDOGAPfTUygH8quZ8zAi9WwefToDwJwipJBYk2IiEoMP5Mk39c06k
	 vILROIJk0RQI3wBHst7OYs4ACgY8GlpRgR7J1D1zpIJSKlqRFJrWuNJJwjzYiNGWFv
	 u+tSoa6qJwzbArDMIMe7uXp9eNofO+GTpSebrQpphk3ClQE2nN2FILGytVyaTAfiyR
	 cF+u1zA3L72pA==
Date: Tue, 1 Dec 2026 12:33:15 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Aaron Erhardt <aer@tuxedocomputers.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Cristian Mazzotta <cmmazzo@icloud.com>, Armin Wolf <W_Armin@gmx.de>, 
    linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
    linux-leds@vger.kernel.org, Tim Guttzeit <tgu@tuxedocomputers.com>, 
    Werner Sembach <wse@tuxedocomputers.com>, 
    Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, 
    Hans de Goede <hansg@kernel.org>, Pavel Machek <pavel@ucw.cz>
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via hid-lamparray
 helper
In-Reply-To: <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
Message-ID: <n4r1s38r-r33s-10ns-23r2-s32qo4n6700o@xreary.bet>
References: <20261020-hid-lamparray-v7-0-47418b667b47@tuxedocomputers.com> <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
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

On Tue, 1 Dec 2026, Aaron Erhardt wrote:

> > Add a new hid-lamparray helper module and integrate it with the
> > hid-generic driver.
> 
> Since this has been sitting around for a while without any feedback by a
> maintainer I think it's valid to raise the question whether this will ever be
> merged or what changes would be required to get it merged.

Because maintainers are swamped by all the LLM-assisted patch submissions 
that we're being constantly bombarded by. Please be patient, thanks for 
understanding.

-- 
Jiri Kosina
SUSE Labs

