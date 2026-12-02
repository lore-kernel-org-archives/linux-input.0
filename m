Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204881;
	b=i/d0OEHeT5rAD3KdQhPrdz1B9U82lAXdkQvRSnmabrvCO4tv3AZ7fvonjP2Z+FPR5ppd
	 GRYYHc5Pd5Sw11bNkoSSEXJ1aWexO6vTohjNa9ZDEZ1lYNiBFuloYfQ7Bbhm/COTfuZaV
	 O8NDtHI+w92wbCFvgfwiltzyDL0rEfJBmdjqM6PEzY5ifaLHxgYPfpfkegUyH7yoQ8f61
	 vplCnPZDL2HJszEdpKIRBJZP6XpCGvZZhWgyANns89qCJQ7URgfZi9YLWvpBdxeRsq7au
	 siGBGDLQBSGpJOGuFXDCudPE+qq/pmqpp0YSMfT3elllJ3KsCTHuULo51wk8iIyBk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vPJ5sfmtENpY3DInMNzEYqplD8TLwWDf8y0Oe3dJbYA=;
	b=HvuYOk92V/+8UlINYbohmOu8k2npgtWFklgn8bxgJaayKVySMuILPskMQdqP43bx/1pJ
	 NQkTlz6FYFvFEbJZ7BlpSQmWq1PCuNcgiErWEp0gHpIL7pExQy1WrP/iF3x37zwwBDIF8
	 UdsSjbHR8flUQXAsdcG5poTrhYtLawKHMJgMoixe26NE5ZcZYkMsF6RQm2OUDXu6z4lw6
	 xe7Ca2QMO/GiMGU6ca/Sdr3KptW7W05yVnXTQeUV1N4BfkD2ne8dnWbBJO7AhI9p7R6rY
	 kfW9mPRgW3lHI8gIWdEXsKVTxUbEQDor7F8797b/rni0I8OVbYVijTXS19GcxXZdJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t+4ZWRvo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F48606A33B;
	Wed,  2 Dec 2026 09:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t+4ZWRvo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9A51F000C1;
	Wed,  2 Dec 2026 09:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796204880;
	bh=vPJ5sfmtENpY3DInMNzEYqplD8TLwWDf8y0Oe3dJbYA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=t+4ZWRvoDi304vyq1NpaLLhKpRp5Dt80c2SnlspF3USLjd+SbFLL6RAbuFHP8uaG4
	 78vn85DtHFjGTB/BGICshHRYMc1yn/0I8sKfQheL3lzeFkeYjjctslQcfa2sD0Jxwt
	 kQIHtufzDi4SCL+qVWTGDPX/UKd1mbjCf2m4b96I=
Date: Wed, 2 Dec 2026 10:47:57 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rahul Priolkar <rahul.priolkar@asu.edu>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] tty: sysrq: serialize sysrq_toggle_support()
Message-ID: <2026120219-colonize-pouring-2b95@gregkh>
References: <2026120242-corridor-chase-3d79@gregkh>
 <6b0fe37a.fa539071.2f0826.409f@mx.google.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b0fe37a.fa539071.2f0826.409f@mx.google.com>

On Wed, Dec 02, 2026 at 01:23:06AM -0800, Rahul Priolkar wrote:
> Hi,
> 
> Thanks for the response. Here's the patch.
> 
> -- >8 --
> 
> Concurrent enable-mask updates in sysrq_toggle_support() can both
> register the static SysRq input handler, corrupting input_handler_list.
> 
> Serialize the mask update and the corresponding handler registration or
> unregistration with a mutex. Both callers run in process context.
> 
> Fixes: 97f5f0cd8cd0 ("Input: implement SysRq as a separate input handler")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rahul Priolkar <rahul.priolkar@asu.edu>
> ---
>  drivers/tty/sysrq.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
> index f4571d05b..882d7ae43 100644
> --- a/drivers/tty/sysrq.c
> +++ b/drivers/tty/sysrq.c
> @@ -1100,11 +1100,17 @@ static inline void sysrq_unregister_handler(void)
>  
>  #endif /* CONFIG_INPUT */
>  
> +/* Serializes enable-mask updates with the handler (un)registration they imply. */
> +static DEFINE_MUTEX(sysrq_toggle_mutex);
> +
>  int sysrq_toggle_support(int enable_mask)
>  {
> -	bool was_enabled = sysrq_on();
> +	bool was_enabled;
>  
> -	sysrq_enabled = enable_mask;
> +	guard(mutex)(&sysrq_toggle_mutex);
> +
> +	was_enabled = sysrq_on();
> +	WRITE_ONCE(sysrq_enabled, enable_mask);

Why WRITE_ONCE if you have a mutex?

And you have a mutex that only works for writing?

what exactly is the "bug" here you are trying to fix?

confused,

greg k-h
