Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357343;
	b=psixEsOisys+9I5CAPRwCYVATvYb+TwT2ODgVGZZqBfSSfyseErF6YxycQi/PlURBPuu
	 gkuXc2WwqVuWFpTU6mqr/eU4tWhGYMCKuoRz3gtUpsUuUnrWG3F+TqxM830vSR53ih9CI
	 WoemMpfHa5ne6+t2PRDE9PSbKAUzuxHikRuuLV9w1rbsbcrBydhYOuRNgQODSRwjUhISN
	 cTr45gRGUxknGfQu8Gi4gRM0wAZQ4PGcinByx075Nt72crzGq3rXkEipf43aX/5Da6kBB
	 cP7OyWyhmjDEN2sV0GOL03wYsII5o5K3QIupnUmgJMlwkxGC2M/3ZW+uR9PrdZYm9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DowgMSIkLHZLis/VGDdTNZxCkylqxFNn22aLzGAIO30=;
	b=csc3RqCDqn3wsz2Qm3hQW/flDmr0yqYmZCf5CroVXwyYoWHzJ3v128bgeI15gpxVi3C1
	 fnQ6x1l80wHpOAcB9s1uPPGQY+HdHXWGrFi4sg+iCa8rdJ00GTzyL38TLCasseLV+vjK4
	 neGv5P47dysOgchexbEYHhIHqRowPXED3XInfpzJaVhWhuhz+1TT12V8BGYuTWAYcIHyS
	 Gug0K4wu3vn6q86D9IWCK5dh2CXmVq3ivz6xYfjuKq+muyqQvTIB2U3dCxtavWPURNO3S
	 PQ2pbCnnUlmsCFAv+xKJY2u7jUA4HFA/fupnSDIhLCPOh2Q5klAAKwKjVJoFmepcNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEG8aZEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EE9606A32D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 17:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEG8aZEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5101F01564;
	Tue, 15 Dec 2026 17:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357343;
	bh=DowgMSIkLHZLis/VGDdTNZxCkylqxFNn22aLzGAIO30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NEG8aZEdbL/tVgFh/hQxL4lk57Y0qHi020DkyR0UjCqlpKeqeITD4wWCYBeAQzzC+
	 yGM8JE9UQ+3eu1EvppD1NN6Dw3bFoP/Ud36EfS1jbjzEw+EJeJ+LkzgUf858gN/12J
	 Ui0K3QkT6x4eCSI07FaPGQMTK4FeNIu+L3zEOhAqRW5JX1c/RKrF62GQQHt5tGMrj7
	 XDzhjcn68B5sl1D02MWD22Fta+VV8bdBN/5UQTHQhaPTYG3gd7TCTfektfbXHPJ6VC
	 y51tsuRbldFJEB36ML57BF49wlHIw8vbdQwDKTXs9sTfLABw4XUURT76a5Wd5AEHl2
	 DQ9FqmErFraFg==
Message-ID: <sashiko-outbox-271194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] HID: hidraw: don't wait for read_mutex for
 IOCB_NOWAIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215-nowait-hid-fixes-v2-2-254e5ef62388@kernel.dk>
References: <20261215-nowait-hid-fixes-v2-0-254e5ef62388@kernel.dk>
 <20261215-nowait-hid-fixes-v2-2-254e5ef62388@kernel.dk>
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
Date: Tue, 15 Dec 2026 17:55:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: hidraw: EPOLLIN poll key breaks io_uring and disconnect
  wakeups
- [Medium] HID: hidraw: wake_up_interruptible_poll() starves
  EPOLLEXCLUSIVE waiters
- [Medium] HID: hidraw: unconditional shared waitqueue wakeup causes
  wakeup storms
- [Medium] HID: hidraw: hidraw_poll() reports EPOLLIN while read_mutex
  is held
- [Low] HID: hidraw: unmarked reads of tail and exist after
  mutex_unlock()
--

commit 8b30e9603e8efc0902115a3f53c08fb08af5e958
Author: Jens Axboe <axboe@kernel.dk>

HID: hidraw: don't wait for read_mutex for IOCB_NOWAIT

This commit makes IOCB_NOWAIT reads fail with -EAGAIN via mutex_trylock()
instead of blocking on read_mutex, and wakes the hidraw waitqueue after
unlocking if reports remain or the device is gone.

> diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
> index 8615a6a387df7..20041ffb9d0e5 100644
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
Does returning -EAGAIN here while hidraw_poll() still reports
EPOLLIN | EPOLLRDNORM cause contended IOCB_NOWAIT readers to busy-spin?

list->tail is only advanced after copy_to_iter() finishes, so
list->head !=3D list->tail remains true across a page fault while
list->read_mutex is held, and hidraw_poll() does not check
list->read_mutex.

For single-shot IORING_OP_READ or IORING_OP_READV, __io_arm_poll_handler()
sees EPOLLIN, immediately removes the waitqueue entry, and returns
IO_APOLL_READY.  The request spins through all APOLL_MAX_RETRY (128) poll
and task_work retries before falling back to io-wq instead of parking on
hidraw->wait for the unlock wakeup.  A userspace level-triggered poll() or
epoll_wait() loop issuing preadv2(..., RWF_NOWAIT) likewise spins at 100%
CPU until copy_to_iter() completes and unlocks read_mutex.

[ ... ]

> @@ -111,6 +115,16 @@ static ssize_t hidraw_read_report(struct kiocb *iocb=
, struct iov_iter *to)
>  	}
>  out:
>  	mutex_unlock(&list->read_mutex);
> +	/*
> +	 * Wake readers that failed the trylock, poll can't see the mutex. A
> +	 * disconnect wakeup may have been taken by such a reader, so wake on
> +	 * !exist too. The smp_mb() in wq_has_sleeper() orders the unlock
> +	 * against the loads of ->head and ->exist.
> +	 */
> +	if (wq_has_sleeper(&list->hidraw->wait) &&
> +	    (READ_ONCE(list->head) !=3D list->tail || !list->hidraw->exist))

[Severity: Low]
Are the unlocked plain reads of list->tail and list->hidraw->exist data
races under KCSAN?

Once list->read_mutex is released, another reader on the same file can
acquire it and update list->tail, while drop_ref() clears
hidraw->exist =3D 0 without read_mutex (and hidraw_report_event() writes
list->head =3D new_head without WRITE_ONCE()).  Using READ_ONCE() (or
snapshotting list->tail before unlocking) with matching WRITE_ONCE() on
the writers would avoid these unmarked data races.

> +		wake_up_interruptible_poll(&list->hidraw->wait,
> +					   EPOLLIN | EPOLLRDNORM);

[Severity: Medium]
Can passing a non-zero EPOLLIN | EPOLLRDNORM key to the shared
hidraw->wait break io_uring poll and disconnect wakeups?

All open struct hidraw_list fds share &list->hidraw->wait, while report
availability and revocation are per-fd.  In io_uring, io_poll_wake()
stashes a non-zero wakeup key into req->cqe.res so io_poll_check_events()
skips vfs_poll(), delivering spurious POLLIN | POLLRDNORM completions to
empty or revoked sibling fds armed with IORING_OP_POLL_ADD.

On device disconnect (!list->hidraw->exist), hidraw_poll() reports
EPOLLERR | EPOLLHUP rather than EPOLLIN, so this key completes
IORING_OP_POLL_ADD waiters watching EPOLLIN with POLLIN | POLLRDNORM
instead of POLLERR | POLLHUP and drops the disconnect wakeup in poll(),
epoll, and io_uring for waiters monitoring only EPOLLERR | EPOLLHUP.

The commit message also says "Wake with an EPOLLIN key, like a new report
would", whereas hidraw_report_event() and drop_ref() both call
wake_up_interruptible() with a NULL key so each fd re-evaluates its own
state in vfs_poll().

[Severity: Medium]
Can wake_up_interruptible_poll() starve an EPOLLEXCLUSIVE waiter on
another fd sharing hidraw->wait?

wake_up_interruptible_poll() passes nr_exclusive =3D 1 to __wake_up().  If
an idle sibling fd1 has an EPOLLEXCLUSIVE waiter for EPOLLIN queued ahead
of an EPOLLEXCLUSIVE | EPOLLET waiter on fd2 that failed mutex_trylock(),
ep_poll_callback() on fd1 matches EPOLLIN and consumes the single
exclusive slot, stopping __wake_up_common() before it reaches fd2.

The waiter on fd2 then stalls indefinitely despite unread reports
remaining in its ring buffer or device disconnect.  Using
wake_up_interruptible_all() or a per-hidraw_list waitqueue avoids
cross-fd exclusive wakeup theft.

[Severity: Medium]
Does unconditionally waking the shared hidraw->wait here cause wakeup
storms and spinlock contention on uncontended reads?

Because epoll_ctl(EPOLL_CTL_ADD) and any other open fd sleeping in read()
or poll() keep entries linked on hidraw->wait,
wq_has_sleeper(&list->hidraw->wait) is persistently true even when
IOCB_NOWAIT is never used and read_mutex is uncontended.

When draining buffered reports in a loop or via multi-segment readv()
(where hidraw_read() calls hidraw_read_report() once per segment), every
report except the last runs smp_mb(), takes hidraw->wait.lock with IRQs
disabled in contention with hidraw_report_event(), wakes unrelated
sleeping fds, and re-enters ep_poll_callback().  Gating the wakeup on a
per-list flag set when mutex_trylock() fails, or using a per-hidraw_list
waitqueue, would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nowait-hid=
-fixes-v2-0-254e5ef62388@kernel.dk?part=3D2
