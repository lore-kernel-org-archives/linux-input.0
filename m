Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098936;
	b=ak42FkIbu6TCm36m2AxP6joEbMfkSxLQPvT7oXE16WIjgjQ/kbMJkT5tAtf4/qlrxSLZ
	 uw+A4Q0Fbg2gFEg1y+GjRNfl8hvz1qHub4VxECVnp8jSHTToodfDhcNUEFkgQYuX8ImXe
	 KdpEi1stYX0vpoir84DXhfL1/gZs1bo9RXdj+f9iy9kpv+OOS3ChrQDcP5t8sThYhVyG5
	 8OgfBm+C9LkWWuAdrD8kMtGLMlG+SLwST4L8minj+k+93mcZmihk5T+Jn+DM9GsNjHFTG
	 TF5yzfafRlxg5SoBdNQIdSFpNwoHu+3UwM725pHVlXAjdUB/crCmr1YEwOZtwmqMvmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098936;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rpcaZFlLNiBdkjjiS2taEWzLi81dfhT9pZNKdhj02nk=;
	b=Xi01Tw3WlFbqRG8tgjXZmSb9GKr5Wz6agJXKa6cjooeRFh1JgBd6JT8J3260RRBNckwX
	 B/uiJAsQMA3M7LulxcOoUjZLpTzI8Q2mdlwO2PCMEPgN/oALHa2AKSzukPFsuay2y6Ybl
	 oHQPmCQmKi4unTlgQRnaIzZLKmHRC7bytzkItS1XZJoXFZcqfeaWgX9i5FZ0NhuISvmtO
	 aL861uoPUqWm4rk2yOduFNcBt3vdLOWs6WrD3v4oEv8KeOvPY8Jo/+LpRuN7bvbGld48n
	 kPPc8ojFleo0BEH4IsEHJyaFWTYtu5smctabszkQqpPK8qIiIxSVe/SIw+NsBStxTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iOa1WVVR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4F5606A31A;
	Thu, 24 Dec 2026 07:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iOa1WVVR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49FA01F000D9;
	Thu, 24 Dec 2026 07:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798098935;
	bh=rpcaZFlLNiBdkjjiS2taEWzLi81dfhT9pZNKdhj02nk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iOa1WVVRXmXX0ZFQQSdRL/3fMGk/KP3UmSU7Ma+9hSuEsxGgxSWwiGnmSe+A3zT/0
	 Dd4Nx1R2wy6Y3Ki5iAN9GQ8Kjt4DxNTixAy6CdgVBe9KFwNGzGbYZCLpkTGmkGoCXd
	 nP8ysYA+b8hli/PWhUzhVlp9m2ZAF8f8UGclqk7g=
Date: Thu, 24 Dec 2026 08:54:44 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Brian Mak <brian@bmak.me>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>, linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] HID: core: Keep the device powered while removing a
 driver
Message-ID: <2026122415-guts-rubber-a7bb@gregkh>
References: <20261224045519.615749-1-brian@bmak.me>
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
In-Reply-To: <20261224045519.615749-1-brian@bmak.me>

On Wed, Dec 23, 2026 at 08:55:19PM -0800, Brian Mak wrote:
> Unbinding the HID driver of a USB device through sysfs, or removing its
> module, can race with runtime suspend of the device. The interface stays
> bound to usbhid, so usb_unbind_interface(), which would resume the
> device, is not called. hid_suspend() can then use memory that
> hid_device_remove() has already freed.
> 
> Unbinding and binding hid-generic in a loop, while the device suspends
> and resumes, shows this:

Then don't do that.  unbinding is a root only, debug thing, never rely
on it for any real functionality.  If it breaks, you get to keep the
pieces.

thanks,

greg k-h
