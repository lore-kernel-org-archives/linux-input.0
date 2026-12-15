Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310949;
	b=WUJYK4M0kQjYQhrqZZ965Tx39Y3SeSUqHarPDfpXgo/9/h6PqRmEB+8TaqHyvozrxvaL
	 WjL9IxG834kHETTcZBWPD6+myUhKBLLRd0DCSD0pQhGZYH8X75bATjKYpe+9CrLsTs+SL
	 qRdzt/iPDal5luaYl4J2nuUx3/++PEsao4qkEqaoERe+MT2zMG2aJKdPWM/I0bAtSgpfM
	 20Zymlqhj5uFFwdztOxReQSyCA0DCHjrNHEmRSkoQgR8VmfYBuRisLgHEO5tTjZkZFEdw
	 DfYeLIc1xi7zkUHD02ReScT1tqMxRFtI34eqjaZ9sVuNpn8UbSbTe/x1XyFrZYq8Z8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310949;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T+bMcdoHZWxzx9ndHoPfIl9yym737m+sKMf+sf3psRA=;
	b=4cI9xyp7et1dvwzc8l+doW49udZ9KNBY/Tug4McoCgGwv6KyF2tiYemka+oha0MY+hwR
	 V/3ykVwhQdfCVG89COzWav5q1ONDw42S2AWdIYlzniPmOu9asmdBxYz9yw5MNax02Hhiy
	 zWe4QCPQL42Wu2BoHC5pT6STodsWjXG+1JhAtW8q8bSe0eGT505Ha7l5lMbwUMZnKMFx+
	 pE/04MKEGt559eZbcMfwIknfjYWBkDGjGYTuYoWXpflOkch2z3hILkJLQ84nqNYBNM+p5
	 rAwvYp5QrBrQNBPYPng+Z6Ralg7TLhbCL4/n2UvkkNTe58Nv/3vF0M1PSsUSKa0D+kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dymFGu82;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5472F606A31D;
	Tue, 15 Dec 2026 05:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dymFGu82
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766D61F00936;
	Tue, 15 Dec 2026 05:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310949;
	bh=T+bMcdoHZWxzx9ndHoPfIl9yym737m+sKMf+sf3psRA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dymFGu82cV9WEsrhM/mHKGFzWzPEZXvnjhSI6jNWaeBBd4KhJ6dhRwlM8SG4bpooZ
	 +yHXKB7188M6i19ZyrQ4cfspLqe1sBhOti5rOsAn1bRC6B4HuzAotydlArA3gVv8QS
	 M8268N13U5EuZJU7hbemJ5iyottL7B1WcQTT/KUZ34ykyXCGSCVTztjKWk8xozRIxs
	 t6I4KhHjLL/4iojupNB8iuYYNQ0w/aV5r3Te8nGjAEGuyYkfVnr0e7qPHDVT4svzSd
	 rfdRWa3c6cTVokrJMbfzBkZ/NDLu7EKBb1hi07xC5MmXpF2619kdcAIlrB4Uv/IVf/
	 KygGxE03mjUNA==
Date: Tue, 15 Dec 2026 06:02:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Henri Ommer <henri@ommer.net>
Cc: dmitry.torokhov@gmail.com, job@noorman.info, Frank.Li@nxp.com, 
	conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org, linux-input@vger.kernel.org, 
	phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: touchscreen: trivial-touch: Add
 hx83102d
Message-ID: <20261215-flashy-chachalaca-of-development-cdcf63@quoll>
References: <20261214145207.7626-1-henri@ommer.net>
 <20261214145207.7626-2-henri@ommer.net>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214145207.7626-2-henri@ommer.net>

On Mon, Dec 14, 2026 at 03:52:05PM +0100, Henri Ommer wrote:
> Adds the Himax hx83102d touchscreen chip compatible string. It is mostly
> software-compatible with the hx83112b but needs its own compatible to
> verify the model ID.
> 
> Signed-off-by: Henri Ommer <henri@ommer.net>
> ---
>  .../devicetree/bindings/input/touchscreen/trivial-touch.yaml    | 2 ++

So the first version properly addressed... Please use b4 for sending
patches.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

<form letter>
This is an automated instruction, just in case, because many review
tags are being ignored. If you know the process, just skip it entirely
(please do not feel offended by me posting it here - no bad intentions
intended, no patronizing, I just want to avoid wasted efforts). If you
do not know the process, here is a short explanation:

Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here ('b4 trailers -u ...').
However, there's no need to repost patches *only* to add the tags. The
upstream maintainer will do that for tags received on the version they
apply.

https://elixir.bootlin.com/linux/v6.15/source/Documentation/process/submitting-patches.rst#L591
</form letter>

Best regards,
Krzysztof

