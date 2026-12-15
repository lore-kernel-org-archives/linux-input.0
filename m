Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293289;
	b=46Pjl2OnU3nNaeBt15ZrXn3Ew0t1lJdgbUYgcyINyQ1bvIVfPD24jSjAf4Tf/gNhom8s
	 HR3PoyG9FsoT6xEu7Nu7ke7tpJGbAlo7DZdz+3lyq5+HMserY6Crx4Y6V5b2/RLJk6aGw
	 jU3REXVfTgiwmf7ZuvkUFDnxrv8Ev7gBJ0kmya1dtj7TOEIK33DxbedbyHVK5SbDpDisH
	 u2dyHwr6g6l2l23JypfpL/1z0mFI+pubNjgVge2XwdvZVr9y9yNZuyXLN01Ol2AKu9T4B
	 uMHwajCI8r8YozWOV1xuCDp+VU0kf5Vf+AgeN7FmHVuIZ+cxxNrS9NpGOU97+k6RWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=35NTtmBdAC8knBC1ifWGWIpUqgNmZ7U8pfPmsvlOzM8=;
	b=MTuTXHAODl0IGo60K9RL+MxwI/REj6FB+IuCtHNWAL9JQ/NzX+6PNVQEHAfZt61P+cnR
	 Q31qFpVJ9XV5ndjGQ9Q0bLyWxFzUH3uL0/zCOpTwgJ3pAOZZ81//QEpj3+i1kXAoxMoxL
	 83A3dDx0xrP4MjJV62oJYudKcop91Q/Agx2dsrLY3HZQzTYxGMrzQ9+mQvafZwznB1zU7
	 Ei2O5HJ6LEXrBoiu8C32J/iNlN4ltvhJbSjLwv1N5bGpeq3FdGaDqlPPxlgaDIFQ+Q90M
	 azy92ZBkFzpREKhiO/0plHrY9xsQr1BVP5qVKrPz1VBWty1Oi3vuQDk+56GZnmJoDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbCDvg70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2445606A332
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbCDvg70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E4E1F01565;
	Tue, 15 Dec 2026 00:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293289;
	bh=35NTtmBdAC8knBC1ifWGWIpUqgNmZ7U8pfPmsvlOzM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MbCDvg70WpBMxghhdblLs3h5L/pQ4qOExMUf6eYm0XrMAzOkxrPktaYJXmNGMTY6v
	 ZdvQn/crhkh0H48dzDMlEAxRJtFI0BnAb8qEH+/qH+bI6J7oOFVGs1BxJ//gCfnmUo
	 BFiyFhOvQ8yJVJ4w89GLByt7rlbhY6LXyf4t7LE2aBHi3Jwbe8+42ANcPbeGzm99GY
	 DJhOo8merB0ACzSVyukYxI5M7sAiPIYeB+n/i17ecenqClTAcxAtg3tb5NHC1sZ8mW
	 +VWNK+HPm742HrYdzqdn+KIMpP9bevoDtHvuyOWumga81+ik8Mb2CYWS2o24shlDo/
	 yo4hswMh3P4NQ==
Message-ID: <sashiko-outbox-269674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] HID: hidraw: don't wait for read_mutex for
 IOCB_NOWAIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261214-nowait-hid-fixes-v1-4-a27ed949ab58@kernel.dk>
References: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
 <20261214-nowait-hid-fixes-v1-4-a27ed949ab58@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 00:08:08 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: hidraw: wake_up_interruptible() starves EPOLLEXCLUSIVE
  waiters
- [Medium] HID: hidraw: missing disconnect check on read_mutex unlock
  wakeup
- [Medium] HID: hidraw: missing smp_mb() and READ_ONCE() after
  mutex_unlock()
- [Medium] HID: hidraw: unconditional shared waitqueue wakeup causes
  cross-fd storms
- [Medium] HID: hidraw: hidraw_poll() reports EPOLLIN while read_mutex
  is held
--

commit 4c3211b7cd7b74012703f60ee72cffd4360c556e
Author: Jens Axboe <axboe@kernel.dk>

HID: hidraw: don't wait for read_mutex for IOCB_NOWAIT

This commit changes hidraw_read_report() to trylock list->read_mutex
when IOCB_NOWAIT is set, returning -EAGAIN if the mutex is held, and
wakes &list->hidraw->wait on unlock when unread reports remain.

> diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
> index b0084a255adff..309bfd9b132d2 100644
> --- a/drivers/hid/hidraw.c
> +++ b/drivers/hid/hidraw.c
> @@ -59,7 +59,11 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, =
struct iov_iter *to)
>  	if (!count)
>  		return 0;
> =20
> -	mutex_lock(&list->read_mutex);
> +	/* held over the copy to userspace, which can fault */
> +	if (!(iocb->ki_flags & IOCB_NOWAIT))
> +		mutex_lock(&list->read_mutex);
> +	else if (!mutex_trylock(&list->read_mutex))
> +		return -EAGAIN;

[Severity: Medium]
Can hidraw_poll() still report EPOLLIN while another reader holds
list->read_mutex across copy_to_iter()?

list->tail is only advanced after copy_to_iter() finishes, so
hidraw_poll() keeps returning EPOLLIN throughout a page fault.  A
contended oneshot io_uring IORING_OP_READ gets -EAGAIN, arms poll, and
sees EPOLLIN in __io_arm_poll_handler(), reissuing instead of sleeping.

That causes 128 poll and task_work retry cycles (APOLL_MAX_RETRY) before
falling back to io-wq, and makes level-triggered poll() or epoll_wait()
callers using RWF_NOWAIT busy-spin until the fault completes.

[ ... ]

> @@ -111,6 +115,9 @@ static ssize_t hidraw_read_report(struct kiocb *iocb,=
 struct iov_iter *to)
>  	}
>  out:
>  	mutex_unlock(&list->read_mutex);
> +	/* wake readers that failed the trylock, poll can't see the mutex */
> +	if (list->head !=3D list->tail)
> +		wake_up_interruptible(&list->hidraw->wait);
>  	return ret;
>  }

[Severity: Medium]
Does wake_up_interruptible(&list->hidraw->wait) starve EPOLLEXCLUSIVE
waiters on this fd when another fd on the same device is idle?

All open hidraw_list instances on the same minor share &hidraw->wait.
Because wake_up_interruptible() passes nr_exclusive =3D 1 and key =3D NULL,
ep_poll_callback() on an idle fd queued ahead of this one treats
pollflags =3D=3D 0 as a match and consumes the sole exclusive wakeup.

An EPOLLEXCLUSIVE | EPOLLET reader on this fd that failed the trylock
then stalls until another hardware report arrives, even though unread
reports remain.  Using wake_up_interruptible_all() or a per-hidraw_list
waitqueue would avoid cross-fd exclusive wakeup theft.

[Severity: Medium]
What happens if the device disconnects while list->read_mutex is held on
the last buffered report?

drop_ref() sets hidraw->exist =3D 0 and sends a single wakeup on
&hidraw->wait.  An edge-triggered IOCB_NOWAIT reader (such as
IORING_OP_READ_MULTISHOT) woken there fails mutex_trylock() before
!list->hidraw->exist is checked, returns -EAGAIN, and goes back to sleep.

When the holder finishes copying that last report, list->head =3D=3D list->=
tail
so no wakeup is sent on unlock, and the reader hangs permanently instead
of completing with -EIO.  Checking list->head !=3D list->tail ||
!list->hidraw->exist before waking would cover disconnect as well.

[Severity: Medium]
Is a memory barrier needed between mutex_unlock(&list->read_mutex) and
checking list->head !=3D list->tail?

__mutex_unlock_fast() only provides release semantics, so on weakly
ordered architectures the load of list->head can be reordered before the
unlock store:

CPU0                              CPU1
hidraw_read_report()              hidraw_report_event()
  load list->head (stale =3D=3D tail)   list->head =3D next
                                    wake_up_interruptible(&dev->wait)
                                  hidraw_read_report(IOCB_NOWAIT)
                                    mutex_trylock(&list->read_mutex)
                                    -> fails, returns -EAGAIN, sleeps
  mutex_unlock(&list->read_mutex)
  /* skips wakeup: head =3D=3D tail */  <-- missed wakeup

CPU1 then stalls with an unread report queued.  Separately, reading
list->tail unlocked races with another reader updating list->tail (and
list->head with hidraw_report_event()).

Adding smp_mb() after mutex_unlock() and using READ_ONCE()/WRITE_ONCE()
on list->head and list->tail would fix both the reordering and the data
race.

[Severity: Medium]
Should this wakeup be gated so uncontended reads do not wake every other
fd on the device?

Every exit with unread reports left calls wake_up_interruptible() on the
shared &list->hidraw->wait, even when no reader failed mutex_trylock().
When one fd drains queued reports (for example via readv()), each report
takes the IRQ-disabling waitqueue spinlock and wakes all idle fds.

Gating the wakeup on a per-list flag set on trylock failure, or using a
per-hidraw_list waitqueue, would avoid that contention and the cross-fd
wakeup storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-hid=
-fixes-v1-0-a27ed949ab58@kernel.dk?part=3D4
