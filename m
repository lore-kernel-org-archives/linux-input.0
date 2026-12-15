Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347858;
	b=451TR2RSZdvtmKFvmDgpQ1oQTfWGVOmZHeiXMSgnN+S4VLDv8CCVhx9WIpIhNHL4w1es
	 +GVWf6kjM8FFNjNlVXVqVHUdqEjdDr2n8rV8qIlLJjZhK1o3Gn3/tK8SdWLGFVhOm4H1C
	 qOZMua11rmmeIcXhEJ1Bxzzva5vc/+/iNqFk5w4kN46wI5xe86wMUfYVKrwp0bs82kHHV
	 ZJrgZUIB5bRdppAjR9EHOqeTmAclhy8iqjHBnEN7GZgSf+4GX9VDQqqumf3p/QDHvFybb
	 mviOKa4gZrVAKOz+M0OQlxEtsog+TXHJ0niq1wOxEkRN0g8/VGqSt666jg6yWfTqpjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6MSpHYW2RBrLpbmXDho3w9YK5nu096TCs6D50mPwOQE=;
	b=F0OCW4et0rtCEFNXXlUAkpzRpjef5t5c+Vcpf1WOy40vJvu30J34FfojcCKXhWBrChBc
	 HD7xZFmsMgtFw77EhgSXbfbQwJmc6XQXkVspZyvx7DIgBo50/AKbDBfhkDruPs9KF54jd
	 SdAz2alY24hf81ilUW4cjZykZVEQt4A3MYu/mG//jV4zFxGe0m2erQ0a36Vw+IKXJktLD
	 eAY0duPrpj66WcWGcef7nMat/xsblnvMDSfk20v6w7BV7AGHM7LC9g6PU/jB/5qf/PPXO
	 wAo8WbygK3wYDc7cVUiCDcuRCrFf/E9NuzRxP6f2t5GevApVrZ74Ma3ieVl2mvBsNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBI1SzIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8545C606A321
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBI1SzIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE99C1F01564;
	Tue, 15 Dec 2026 15:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347858;
	bh=6MSpHYW2RBrLpbmXDho3w9YK5nu096TCs6D50mPwOQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KBI1SzIAvzWq5pi6/iIlPPobh7QnG8HbWiIIZfOc3O56j8g1M0tUSJDyCRrE3KvA0
	 RnL6nzC9UantvslOwPQjtP8+e9eKaarzDy7Vj8VsNW7g4nY29KsOxZA4S2hwS1pTGF
	 /huaNOWS9SzjHSuXJe687d2eUaINE+klXwlt4iLXOOYerZ3t54vOo8yavVTmSUBlgh
	 brPsRs06mgyjqj5VaTZDsEwsGdDw3jUI+wMeJKg6nwaalZevrM4qmG1Gd1L9zAWCqz
	 FAFBeJNQRqemPNghZ+GJ0KQfvsE/5roN5QIBzKr/+n9iwLaTj5SOdBDtgVUaV+4UDf
	 yKyDgiWQFqoWA==
Message-ID: <sashiko-outbox-270928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: hidraw: wake sleeping readers on HIDIOCREVOKE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Kosina" <jikos@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <so9q5764-6425-6762-pqn4-8pp670nr9899@xreary.bet>
References: <so9q5764-6425-6762-pqn4-8pp670nr9899@xreary.bet>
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
Date: Tue, 15 Dec 2026 15:17:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hid: hidraw: hidraw_read_report() never checks revoked in wait
  or read loops
- [Medium] hid: hidraw: wake_up_interruptible() in hidraw_revoke() skips
  EPOLLEXCLUSIVE
--

commit b0aa9f67702a4de8a5a781f3a3b8095ba1e56947
Author: Jiri Kosina <jikos@kernel.org>

HID: hidraw: wake sleeping readers on HIDIOCREVOKE

This commit converts list->revoked accesses in hidraw_is_revoked() and
hidraw_revoke() to READ_ONCE()/WRITE_ONCE() and wakes list->hidraw->wait
in hidraw_revoke().

> Wake the device wait queue when revoking, and make the wait loop return
> -ENODEV once the list is revoked.

[Severity: High]
Was the hidraw_read_report() change dropped from this patch?

The wait loop in hidraw_read_report() still only checks signal_pending()
and !list->hidraw->exist.  A sleeping reader woken by hidraw_revoke()
re-enters schedule() and stays blocked indefinitely because
hidraw_report_event() skips revoked lists.

Because hidraw_is_revoked() is only checked before taking
list->read_mutex, a concurrent HIDIOCREVOKE can also miss add_wait_queue(),
make an empty non-blocking read return -EAGAIN instead of -ENODEV, or let
queued readers copy buffered reports after HIDIOCREVOKE returns 0.

> diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
> index 1202848bf3719..aef5aa3f69f84 100644
> --- a/drivers/hid/hidraw.c
> +++ b/drivers/hid/hidraw.c

[ ... ]

> @@ -426,7 +426,10 @@ static int hidraw_release(struct inode * inode, stru=
ct file * file)
> =20
>  static int hidraw_revoke(struct hidraw_list *list)
>  {
> -	list->revoked =3D true;
> +	WRITE_ONCE(list->revoked, true);
> +
> +	/* kick readers and pollers sleeping on this device */
> +	wake_up_interruptible(&list->hidraw->wait);

[Severity: Medium]
Can wake_up_interruptible() skip an EPOLLEXCLUSIVE waiter on the revoked fd?

list->hidraw->wait is shared across all open fds on the device, and
wake_up_interruptible() passes nr_exclusive =3D 1 with key =3D NULL.  If
another fd has an EPOLLEXCLUSIVE epoll or io_uring waiter queued ahead of
the revoked fd's waiter, its callback returns non-zero for key =3D NULL.

__wake_up_common() then sets poll_woken and skips the remaining
WQ_FLAG_POLL_EXCLUSIVE waiters, leaving the revoked fd's poller asleep
instead of observing EPOLLERR | EPOLLHUP.  Using
wake_up_interruptible_all() avoids this by passing nr_exclusive =3D 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/so9q5764-6425-6762-=
pqn4-8pp670nr9899@xreary.bet?part=3D1
