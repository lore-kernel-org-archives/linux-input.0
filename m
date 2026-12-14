Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284340;
	b=0a8GqJTQCHS4J8jGQEvg6HLzii2YS8KE1SH65+iW6X3bVF+jrObp6OBqLPmeg8zSdP5a
	 BqZc3DicbZvGZAOy8reQGriDU3ydmzc2mXPkkHwYYAkU2eRm3T0QMWDKsUa8sQ/KQeJhJ
	 qK4+j/nk6uqTMclvxys0QO4gPagykeLQeK1z2/1V4m7y20JpubjviqgTjQ/YtqmLZC6g/
	 WaTUxKR1/6BIxmenD2kgAM5NWB4euY6+UCWBYwWe7gT7Xbtpo1HUT3uynqJp7RqF2B4kS
	 wAq5fXE/+hkiIAdsJ0wGFschgPz1l1CJ7HM/RzlzqorLKw4HTFHbDFZNa4/UK7CTD9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284340;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=iWZPWL3CrP2ZXzsQWKvjlSrN+tV7qkQgQ8cui/UyjEw=;
	b=L+g7FcEN2LeArAxZ9DrBVkWHu1eKt5wYe+EGd4dWlMcRtIXfVENOvA7BZm1qeHwR88jc
	 B10bErbRmwuMmbKMr45wq/wIEXx1+wWlRi6wpQswmK3qZ7U2OOG1hLPpQNLZ6IY6AXRB7
	 ahgDiFK67XslHqImyfTHE7eQnnzeAy6bTdkan18IjVA/H/fDCE7qqsxYmAGdjSSDaianJ
	 QYWRMPI18tcl8psgwhrmWOrdFVwJv3O81KqPzeoeUn5Cekq70q/1wzRmsBs8JcmmTn8aI
	 SmoJdQM4M/nGE4sXer0u6oTEsJhj+V+SPisTUEiACTKwjXUwQlXNtoOq3IjOUyoRJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OLwr/MXD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25493606A697
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 21:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLwr/MXD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206191F01567;
	Mon, 14 Dec 2026 21:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284339;
	bh=iWZPWL3CrP2ZXzsQWKvjlSrN+tV7qkQgQ8cui/UyjEw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=OLwr/MXD+fw5rhrBZKHqvDRL/930cN0yLRELmHHuX5uBzZJpEMd9fN42KEF6m+vG2
	 CYLm9k7kN6HeIXf1yEAEu0uqcZR5JhuDIx91PSUwzLhvXHHrRgb9LRBpmBymhR7TEx
	 XqPZLiaN1Uf5HiQMzLoKyUmYI3xfBeFAJ1IwGIi3PT/v3R1gQ3dDX+IlIth+l+dRlk
	 UNN6lbF0Rt3rW0YPQXIAQ7c6RdFhkO+vpT/ul4ckkrYPOKA8/lhbiIzKQxLUOtjMSv
	 zQQ4Ck0f08mp91rcFyveJUalrykMX50K4cQS+TSBGYXmdrrn3CWJNunGTxFuwQMD3s
	 tLkXtjusXhVJg==
Date: Mon, 14 Dec 2026 22:38:56 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Matteo Bruni <mbruni@codeweavers.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    David Rheinsberg <david@readahead.eu>, linux-input@vger.kernel.org
Subject: Re: [PATCH 2/2] samples: uhid: use a non-zero version
In-Reply-To: <20261126153925.9488-2-mbruni@codeweavers.com>
Message-ID: <7pq39sp6-p3q1-1r47-qnor-o0p47q46319r@xreary.bet>
References: <20261126153925.9488-1-mbruni@codeweavers.com> <20261126153925.9488-2-mbruni@codeweavers.com>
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

On Thu, 26 Nov 2026, Matteo Bruni wrote:

> Signed-off-by: Matteo Bruni <mbruni@codeweavers.com>
> ---
>  samples/uhid/uhid-example.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/samples/uhid/uhid-example.c b/samples/uhid/uhid-example.c
> index 015cb06a2..1aa5667ed 100644
> --- a/samples/uhid/uhid-example.c
> +++ b/samples/uhid/uhid-example.c
> @@ -185,7 +185,7 @@ static int create(int fd)
>  	ev.u.create.bus = BUS_USB;
>  	ev.u.create.vendor = 0x15d9;
>  	ev.u.create.product = 0x0a37;
> -	ev.u.create.version = 0;
> +	ev.u.create.version = 0x100;
>  	ev.u.create.country = 0;

Sashiko is right, this needs at least some minimal changelog.

Please fix that and resubmit v2 of the series, thanks!

-- 
Jiri Kosina
SUSE Labs

