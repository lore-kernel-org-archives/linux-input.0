Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434088;
	b=5U1xroeoi+Y+GDKzHiGf+HpEWIR9k6cZhwyDlokibvzXFIjbhoJKLK6eMIPzKl9T1h/k
	 VM5dfpmbGw4WOcHZBBI0alGcGK/GhFI2TjEgKmZxN5grfDoC7H5vUprr5+D3Ie1zDVke6
	 ugS6ohgjwqKi7KsmCigVjn4bnaJ9ZZsO7Jk8FVwP2y9bpr4base4/6tYOlGjPox8WOo3u
	 tSnmuHD9GTTyvAP3bXw9Fut84pAOu0DP5kg5ROmoY48qcNWIucwmvqLb/X6zyoLvZrnkh
	 RSrEWQOWdUWdyCKdtfJOdpWmHGv+MBTjr85WYG3o7Ll0ot+EBwh3CqLGMXWmezspTKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434088;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=UXIXjNSyjryK5K6nrlf25reTMojqLTwOzB6hdpT7Oak=;
	b=m5HEahSpOx4eVlMQgp6EJBo8/cEABs3tbOdYh72THf04aV14ATQW8TCQ9W0k0i34llot
	 AZ0WnV3MufGPRcjoE4NzjtMZ/mP1yolRwRlLwa8AgnhTrJNI/fAYZXUSBgoDD4PBPLR5B
	 L5AZtNJok2qlVE9jb+1XOlBVUVv+YN6FMduA3HYw4IALO8z4vrRzF9kcKw8CITsEfN2eV
	 NLY5cBFXLKokjUKFaqBkN+4qMWiXFc1cvVHj2nxN+e/PprXwPU98HOdr/QAU1nSUs2geb
	 UY0P4Hi6BXXYJm5+tC02QPd4mvbXx5CzSU/2XLJDzmsFvhdHu5rUtaTLwp7+H2FkEYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vv5mZAR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A95B606A31D;
	Wed, 16 Dec 2026 15:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vv5mZAR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664431F00936;
	Wed, 16 Dec 2026 15:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434088;
	bh=UXIXjNSyjryK5K6nrlf25reTMojqLTwOzB6hdpT7Oak=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Vv5mZAR/5OAzcXNSPdYPSIRewoeWDDzJ86MBNoxWCeZz5SBAcN7QVphtEwcMol6yv
	 RuuKbANOdiyxRDcS3+dW2LOY4kstqOIO96DSyZ6Ka3ErwCVJPdhYLLOtorHANxLUG1
	 7q4hMT0abBloAYhs7t4N7aDAnCbFtIatdWSmt7O1bhipkGlFkePbq2mFZpFPiwWV/K
	 XJr49cW7su4jTSHxx36k0IHUugFo14TppPw7MOaPfxCNRxrWrQ0sui1vfjXBC/5B07
	 v3axTOEKy0fg9rDVHTVbnDcGzLqg/5+AXfIgc++ED4CsfmJrpzKWgffty4usLphEoC
	 CO49OU0l9wRRQ==
Date: Wed, 16 Dec 2026 16:14:45 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: linux-input@vger.kernel.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org, 
    Peter Hutterer <peter.hutterer@who-t.net>
Subject: Re: [PATCH v3] HID: hidraw: wake sleeping readers on HIDIOCREVOKE
In-Reply-To: <s623qqs2-75o7-88o9-5450-840opn82q559@xreary.bet>
Message-ID: <2n51sssp-qpso-5n34-nnp5-1np64r3205n1@xreary.bet>
References: <s623qqs2-75o7-88o9-5450-840opn82q559@xreary.bet>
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

On Wed, 16 Dec 2026, Jiri Kosina wrote:

> From: Jiri Kosina <jkosina@suse.com>
> 
> hidraw_revoke() only sets list->revoked. A reader already asleep in 
> hidraw_read_report() is not woken, and its wait loop never looks at the 
> revoked flag, so it re-enters schedule() after any wakeup. 
> hidraw_report_event() skips revoked lists, so such a reader never gets 
> data either and stays blocked until a signal arrives or the device goes 
> away. poll() waiters likewise are not woken to observe EPOLLERR | 
> EPOLLHUP.
> 
> The revoked flag is also only checked before read_mutex is taken, so a 
> concurrent HIDIOCREVOKE can be missed: an empty non-blocking read returns 
> -EAGAIN instead of -ENODEV, and readers queued on read_mutex can still 
> copy buffered reports after HIDIOCREVOKE has returned.
> 
> Check the flag under read_mutex before dequeuing every report, including 
> after the reader has slept and a report has arrived in the meantime, and 
> in the wait loop (which runs after add_wait_queue() and 
> set_current_state(), so a wakeup cannot be lost). Make hidraw_revoke() 
> wake every waiter on the device wait queue after setting the flag.
> 
> hidraw_revoke() deliberately does not take read_mutex: a reader holds it 
> across copy_to_iter(), which userspace can stall indefinitely (e.g. via 
> userfaultfd), and HIDIOCREVOKE runs under minors_rwsem, so waiting for the 
> mutex would let an unprivileged reader block open/release/connect/ 
> disconnect of all hidraw devices. Only a report a reader had already 
> dequeued before the revoke can thus still be returned.
> 
> The flag is also read locklessly by hidraw_poll() and 
> hidraw_report_event(), so use READ_ONCE()/WRITE_ONCE().
> 
> Use wake_up_interruptible_all(), as the waitqueue is shared by all open 
> files for the given device, and plain wakeup would stop after processing 
> the first EPOLLEXCLUSIVE waiter.
> 
> Fixes: b31c9d9dc343 ("HID: hidraw: add HIDIOCREVOKE ioctl")
> Signed-off-by: Jiri Kosina <jkosina@suse.com>
> ---
> 
> v2 -> v3:
> 
> - fix for situation when hidraw_read_report() could still copy a report 
>   after HIDIOCREVOKE returned 0 (spotted by Sashiko)
> - fix for a situation when a reader holds read_mutex across 
>   copy_to_iter(), and userspace can stall that indefinitely with 
>   userfaultfd or FUSE (spotted by Sashiko)
> 
> v1 -> v2:
> 
> - use wake_up_interruptible_all() (spotted by Sashiko)
> - fix a case in hidraw_read_report() that could lead to lost wakeup 
>   (spotted by Sashiko)

Applied.

-- 
Jiri Kosina
SUSE Labs

