Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379459;
	b=pcW4xzE8WtHQZ5QTZmi33nDgj4cTSk0UYtrFGX7MBdog1IxgTxy153kULrDrgM9mTtJl
	 gfLG8R8tSSHx6e3HwWSN/Da3UgV+zSBNyAVTokOg+a+cDwDT+LsoM7nHahAtfhCeO+uKO
	 JutjYcIaUGU5lZqjd/hMhKFW1PYUCNIn6eaFTDKfeJX0l4YsxzZYhgWNQev3hpbgBhvqq
	 SilQlk9HE4BABxIT8dar5EssRJJ6Vl/OHuoJZZr/BuJgS+1U/hkxqFBEvsEE0S5Mqyo4L
	 8Xe0UCTRzXMl93mRU6aVOEnftDEAGskUSekqRzMSBBpKPS9gINPJXhbthw0IsNEMlwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ug6ebhrquwcEGNIPO4VNwRRN7wCNsHmG6fs1yLNHRWk=;
	b=2Yir+3eByPYqoIG4lG5xX81Hti8C87nlSQHWo3m4pE1cBRBEi662l1wBLwU3+7c4/zRU
	 3DO00oowVsCr7o3f/CBsw5gwV+6GFzrJIf5Yu3GgwC9zHUVq4a9BSq0/Itdq2P+PGYIBr
	 9DlI+nyqqlpKYd3E02KO2wL/K8XazcYdXO1HHcFsAC0bWATLVaTgs5Hg50Bimng/U4ZSG
	 FCLiuNVCD1L2nCgRuFf5s/6nPvwYg6E99Kpg+sbF3vJM+fyCS2YliQJn/xkf/pEoLV8zj
	 YvOFiIKIBBVpuGy4WTlVItvmVyfaltjw4qbNuKAEj28nWYG8wWrhcvyfCCcYbBZjlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cp4SdJW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2844606A31F
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 00:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cp4SdJW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA8C1F01566;
	Wed, 16 Dec 2026 00:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379458;
	bh=Ug6ebhrquwcEGNIPO4VNwRRN7wCNsHmG6fs1yLNHRWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cp4SdJW2kFEEbd3bFlNr0K7k7quNj3AqTS45i25w8XRub8h/wvTwpeB1Cps8D5PUa
	 y2jj6hlXa4uyl3TytGS8mIVS8wbXZquSrQyF7bal3I5nFk5P0JoE5OD72t43gA2Hqw
	 bZGp1l9dvjeT64poGwKsmzcJqHaWMcY6yEmHDO9cBTTiMSOVDv6bTZZ8huFMatE8PC
	 NQWezv81Kz8g1b2UNlMj7fqzChsN4yv+GP6wnd8uuVLmRsK6as8bGXYeKhUDP+Z24T
	 xz/IaIEDV5PCuglV9vi3+WcJ6B0USmB08e/pnmVUXlbuA4jg1EfUTcVUNDlScwV7Se
	 FyRXPFmMqYhjA==
Message-ID: <sashiko-outbox-271660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: hidraw: wake sleeping readers on HIDIOCREVOKE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Kosina" <jikos@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <25qonq47-7rn2-r101-91n8-s2n76o811492@xreary.bet>
References: <25qonq47-7rn2-r101-91n8-s2n76o811492@xreary.bet>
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
Date: Wed, 16 Dec 2026 00:04:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hid: hidraw: hidraw_revoke() blocks on read_mutex under global
  minors_rwsem
- [Medium] hid: hidraw: missing revoked check after wait loop in
  hidraw_read_report()
--

commit bdc02d7f6d915528a8b469037f8030a1bf4a26d5
Author: Jiri Kosina <jikos@kernel.org>

HID: hidraw: wake sleeping readers on HIDIOCREVOKE

This commit checks list->revoked under read_mutex and in the wait loop
of hidraw_read_report(), sets list->revoked under read_mutex in
hidraw_revoke(), and wakes all waiters on the device wait queue.

> diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
> index 1202848bf3719..6c42a2aa2d009 100644
> --- a/drivers/hid/hidraw.c
> +++ b/drivers/hid/hidraw.c

[ ... ]

> @@ -76,6 +81,10 @@ static ssize_t hidraw_read_report(struct kiocb *iocb, =
struct iov_iter *to)
>  					ret =3D -ERESTARTSYS;
>  					break;
>  				}
> +				if (hidraw_is_revoked(list)) {
> +					ret =3D -ENODEV;
> +					break;
> +				}
>  				if (!list->hidraw->exist) {
>  					ret =3D -EIO;
>  					break;

[Severity: Medium]
Can hidraw_read_report() still copy a report after HIDIOCREVOKE has
returned 0?

When a blocking reader sleeps with list->read_mutex dropped, a report
can arrive and hidraw_revoke() can run before the reader reacquires the
mutex:

CPU0                                CPU1
hidraw_read_report()
  mutex_unlock(&list->read_mutex)
  schedule()
                                    hidraw_report_event()
                                      list->head =3D new_head
                                      wake_up_interruptible(...)
                                    hidraw_revoke()
                                      mutex_lock(&list->read_mutex)
                                      WRITE_ONCE(list->revoked, true)
                                      mutex_unlock(&list->read_mutex)
                                      wake_up_interruptible_all(...)
  mutex_lock(&list->read_mutex)
  /* head !=3D tail, exits loop */
  copy_to_iter(...)  <-- copies after revoke

Because list->head !=3D list->tail when the wait loop re-evaluates its
condition, the hidraw_is_revoked(list) check inside the loop is skipped
and execution falls through to copy_to_iter().  Checking
hidraw_is_revoked(list) again after the wait block would prevent a
revoked client from receiving that report.

[ ... ]

> @@ -426,7 +435,17 @@ static int hidraw_release(struct inode * inode, stru=
ct file * file)
> =20
>  static int hidraw_revoke(struct hidraw_list *list)
>  {
> -	list->revoked =3D true;
> +	/*
> +	 * Take read_mutex so that a reader which already passed its revoked
> +	 * check has finished copying before we return. Sleeping readers drop
> +	 * the mutex while they wait, so this cannot deadlock against them.
> +	 */
> +	mutex_lock(&list->read_mutex);
> +	WRITE_ONCE(list->revoked, true);
> +	mutex_unlock(&list->read_mutex);
> +
> +	/* kick readers and pollers sleeping on this device */
> +	wake_up_interruptible_all(&list->hidraw->wait);
> =20
>  	return 0;
>  }

[Severity: High]
Can a stalled reader hang hidraw_revoke() and block the entire hidraw
subsystem on minors_rwsem?

hidraw_read_report() holds list->read_mutex across copy_to_iter().  An
unprivileged reader can stall copy_to_iter() indefinitely with a
userfaultfd or FUSE page fault, so the new uninterruptible
mutex_lock(&list->read_mutex) in hidraw_revoke() can block forever.

Because hidraw_ioctl() -> hidraw_fixed_size_ioctl() -> hidraw_revoke()
runs under down_read(&minors_rwsem), that stall blocks
down_write(&minors_rwsem) in hidraw_open(), hidraw_release(),
hidraw_connect(), and hidraw_disconnect() across all hidraw devices.

Since list->revoked is not set until after mutex_lock() returns, other
threads on the same fd can also keep using hidraw_write() and
hidraw_ioctl() throughout the stall.  If the fault-handling thread
opens or closes any hidraw device, this becomes a permanent deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/25qonq47-7rn2-r101-=
91n8-s2n76o811492@xreary.bet?part=3D1
