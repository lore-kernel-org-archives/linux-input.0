Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279513;
	b=ZN+/ykEtSzFpKm/MFMxhebsA7ST6d6IJnvFo4PriqQPHmvp0/BtraZT+OAciec/20aSi
	 3JpMsNggWEAkbXjtDbpC2k1LqBmNcOO1EcmT9hEyNG2PWmmYybiLbRawttswPSpICHjus
	 nB5mw4TbgC84NwvNQogkdzAKfMSJ+5fx0KqBCjOf1eUqYh18L2tGgspCqWkd0gSiAhULV
	 WAITvI34yq2MkymBX3BJJE4bG/Rc3XZO94t4MaF+E/JennA/ctMH/vxtZW5sD8WHaUTFj
	 Bvchzr+xTe/TvsE5aE2dK+2fpkYUy6cLIivo60diGu60h+XsciDSP7RfFQHGCX8uVTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279513;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=i43dPgCZhII4q3qheObDzSbb4G1w/ywQLIO911+wfYw=;
	b=alCD1BZvehbP8NMmjIWwBAuQ4ERkp5zwFu/MlIFYzkHBruapO7mWTqF1ksRSCYI+rSa6
	 s43MiiZmZItiHLu5njAu9nKuQRk//JbGdtb0ffUtA49N9SZyCH3JxnbepwhQMN9/TrKAP
	 zJQH53Y6DYT5Nuhe4IzOz0X0eUQeq4KXo8Y01hNbsUAsjE8vSp00vd4JNy1GMBIfMQyfe
	 xJMDb0HbDOM3/0CuHre8kYlWL7vzkfI78UuVFfzBmnhtGPZ+HQ4S25QtDOgkaErcAXQbp
	 lDgszW8Os915KtzQWyvAYihxPkhRbsd9u2E5Mj0eXMQ4DS2Q68aQ8/kalLn+aWgVOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fl+vB9H+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84413606A329;
	Mon, 14 Dec 2026 20:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fl+vB9H+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92D941F01564;
	Mon, 14 Dec 2026 20:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279513;
	bh=i43dPgCZhII4q3qheObDzSbb4G1w/ywQLIO911+wfYw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Fl+vB9H+C+TNZBrl9BYzim84HXVyOsRJkt7+uVUE8Ph9mLQ7qbnZveJLEu88HjunD
	 8TmlWW0cvwZRzYJql6GRvFfZiVhr0fHPi6N+jcYmIpntCiaqNSOI+obPIPLllOzwbS
	 UsE7FPTYigDggNPHHwFBsRqOYbE1yD8l47UhVxeU/Z7nURY0lB7QaHWUd/0jTxUsep
	 LB0MVkCfR6L9qjhSWbLIZUez2W3JPH2a/lGxyu8B1xbmo6KHD/GM5fR/sPQ+Qiw/fj
	 7q1HOK/NPePt9IdiIk6af72OJ1ID514lClOP4mSx1cL3Bib+KEpnfRu79pEAW9Qx40
	 8tx8A0jv0wQvw==
Date: Mon, 14 Dec 2026 21:18:30 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jinmo Yang <jinmo44.yang@gmail.com>
cc: ping.cheng@wacom.com, jason.gerecke@wacom.com, bentiss@kernel.org, 
    dmitry.torokhov@gmail.com, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] HID: wacom: guard against NULL input devices on
 successful probe
In-Reply-To: <cover.1795405057.git.jinmo44.yang@gmail.com>
Message-ID: <0os851on-onon-43ro-8p2q-059oqsnqq92o@xreary.bet>
References: <cover.1795405057.git.jinmo44.yang@gmail.com>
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

On Mon, 23 Nov 2026, Jinmo Yang wrote:

> When wacom_setup_{pen,touch,pad}_input_capabilities() returns -ENODEV,
> the corresponding input pointer is set to NULL but probe still succeeds.
> Subsequent irq handlers dereference those pointers unconditionally,
> causing NULL-pointer dereferences reachable from a spoofed HID device.
> 
> This series adds per-function NULL guards across all affected handlers.
> 
> v4 was generated against a tree that predates commit 2f985de0afbe
> ("HID: wacom: fix wacom_intuos_irq NULL pen_input deref"), so patch 3/6
> no longer applied and was dropped.  This respin is against
> hid.git#for-7.4/upstream-fixes (10bc1d627c29).
> 
> Jason's Reviewed-by from v4 is carried on the five patches that are
> unchanged.  It is not carried on 3/6, which was reworked.
> 
> Changes in v5:
>   - Rebased onto hid.git#for-7.4/upstream-fixes (Jiri).
>   - Reworked 3/6.  Commit 2f985de0afbe removed the 'input' local and the
>     dev_dbg(input->dev.parent, ...) deref from wacom_intuos_irq(), so the
>     pen_input guard there now exists solely to protect
>     wacom_intuos_inout() and wacom_intuos_general(), which are its only
>     callers.  The guard therefore reads wacom_wac->pen_input and uses the
>     struct wacom that 2f985de0afbe made a local, and it now sits below
>     the pad block rather than at the top of the function, so a device
>     with a valid pad but no pen keeps reporting pad events.
>   - No functional change to 1/6, 2/6, 4/6, 5/6 or 6/6.

Applied to hid.git#for-7.4/upstream-fixes, thanks.

Please make sure that you don't add extra lines in between the SOB area. I 
had to fix that up manually so that it's properly parsed.

Thanks,

-- 
Jiri Kosina
SUSE Labs

