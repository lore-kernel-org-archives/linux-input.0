Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278561;
	b=4O6zLNmZ6bO9DtCmc07S3lWaxdxcP5wZ5+wXw88OFS7TDDtUVLnEo/1ZhXG7lKb5vR4W
	 QVK0lkjBfqSjJIefr/AZ8kdoLXVWhymqcqc5fQiYxf//n0tVS1tDGoLpyXEbEYiGE3dgv
	 nomlWxY5WZRTlmAwA7jSeCfDtzPNY7xnJaxAyhXorQWQ+mtMIu2X1zByhHvuJL3cxXTu3
	 pb+7YNzBTDFymxrztHV6EqasvLPd+ND6kCAio0udc7aW/kJAoafEJohj/9WOHxB24n3jQ
	 tbM0SV8w2U+l4hCpv/QupEHtpKpN6Uro2fx5JFDeOt6bEMqD6aFiXInL8vqYja0ZL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278561;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=ux+nqkFCeSKxkqeVROCxLi/9lYVOnyVYON8K8c5TZIM=;
	b=iKMwNn1e8LewFUb8vt0B6RiGh4ZMwGk+G792HxaZBCCulzDxzagHrrgH5wb9DYvlSr5U
	 1EBStz8UHzMHsvGjwcjdybbDdwsAYrKd8eQ+A7GA6YqR3Da5sHqos7mQfhvFVxJAVve6m
	 To9GhNhJdcaeqIJuyfXG4SdPDsrQ6Wiw426vPJIRHecquSIUjnSYeQF5htG3jH7e3tIEB
	 JcMDvcrYCQIIaHsEu796oX17V3xoZAOcVQ80r1UxHtOFVtW5SM6GFUz56sawAk6Ksh1QV
	 YfRZKDssPzEEuPZ1LhfVoQ3KxquYXaUj2ZI3ACGT4V/DR9hklVShTieccpfBLvJY7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbZypx2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E997606A324;
	Mon, 14 Dec 2026 20:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbZypx2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7247B1F01564;
	Mon, 14 Dec 2026 20:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278561;
	bh=ux+nqkFCeSKxkqeVROCxLi/9lYVOnyVYON8K8c5TZIM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JbZypx2jwdj3LjrTKRs0qB1+tezcRrJEsP8QXf/UtAdMPLntgKtHqIyhj5os6r0Mg
	 vPrNnfudueAg8Bd/oKe080Bz0U45K8gFVUlq6ODXT1v9I2qbfe06n/OQxY0qHpRcwv
	 KtHI+eP3kxpydzbLqkHU0GN1RUFtz3e/GxGQSZFwK+oI+7Or9JYUlRnFgNiXvQYgOW
	 G+Ne1zfxi+8LbbkFuqCycbafIDiXkTXKFfSuEWZGw/nlYTjpGU6jfhTD20OFJUTvJO
	 MRyd/XJ/Y+sLPp95nYOJkiyPznEHFLZH4yEvDolRXepM+sA2887/zd+dGLtEziJWCt
	 WFniP8rk2ZtHA==
Date: Mon, 14 Dec 2026 21:02:38 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Emfox Zhou <emfox@debian.org>
cc: Even Xu <even.xu@intel.com>, Xinpeng Sun <xinpeng.sun@intel.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 0/2] HID: intel-thc-hid: PRD tables under a drain
In-Reply-To: <20261117105427.319242-1-emfox@debian.org>
Message-ID: <7122q876-6705-7124-3s6o-1r7q113p5qqo@xreary.bet>
References: <20261117105427.319242-1-emfox@debian.org>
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

On Tue, 17 Nov 2026, Emfox Zhou wrote:

> The PRD tables lose capacity when a frame is left unread, and a drain can
> reach a ring that a reset already rewound. Rebuild the tables before the
> engine that reads them starts, hold every path that stops an engine or
> moves its pointers under the lock the drain takes, and stop the drain from
> treating an empty read as a frame.
> 
> Patch 1 does the ring side in the core. Patch 2 fixes the two callers that
> go by the buffer instead of the length they were given.
> 
> Changes in v7:
> 
>   - The two Fixes: trailers the second patch was missing, pointed out in
>     review.
> 
> Link to v6: https://lore.kernel.org/r/20261117102711.270303-1-emfox@debian.org

Even Xu, we could make use of your review of this set as well, thanks.

> 
> Emfox Zhou (2):
>   HID: intel-thc-hid: intel-thc: restore PRD table capacity
>   HID: intel-thc-hid: quickspi, quicki2c: skip an empty read
> 
>  .../intel-quicki2c/pci-quicki2c.c             |  3 +
>  .../intel-quickspi/pci-quickspi.c             |  3 +
>  .../intel-thc-hid/intel-thc/intel-thc-dma.c   | 89 ++++++++++++++++++-
>  .../intel-thc-hid/intel-thc/intel-thc-dma.h   |  8 ++
>  4 files changed, 99 insertions(+), 4 deletions(-)
> 
> 
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> 

-- 
Jiri Kosina
SUSE Labs

