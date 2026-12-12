Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068984;
	b=gjF/fZz88mwMd/qA4Fydlk4cfWzeCZizj/YRXI3jDgtft3gJJmOsNeV7kbq11IqURlcT
	 ZrUTrqsBiDFnECsKkvesyzD8sMjO1ZxZElQYR9OQN3ulyYTumFpLnupDhGpXUQ02Wlfhb
	 v3Frk4FywoK7Yq+zjDzoxiuVcPYf2BeB33nP7RX24RfmDo6j9/725ZWeRbuvMPKiRZQ0e
	 YJwSDdEhgfJFNk774gNUJyn9Djw0MGTN4EyMCJSEWpzAv/oXttSAFY3apCHexmVpX5eLD
	 9Z/um2MkEFkWm2MlRgrZ4KSUf9MxVGplJ+dZM2rOv8hbV8i/xa+RqMJjd00HRvVS3ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ICw0YwRU7dQe/nySq8zYFSNUnBh+i3DdXFnS6o3q958=;
	b=j6hEBEVBlY1J8407eMyxtj5ChnQUQEmM6FSt4Dorvmvf9BlJ4E9LjXiVPuyeMhh5gcEt
	 K0CXAQIRpx+ETo4q0PL0a67n8MTjJqS/phBQbpoI1ecZjmbhRVtUl7jJdFIse1oxdPw9P
	 mH13775qL2RbLZTI8nrfe0z7qzDFykMpJ8ylVfr5YEIThn6R2CbzVIyWUjocm+M0M5AIv
	 27mrR8x635P2xNYydU9XLqC/JP1h/kCsv/DvCrQO9JtXbGWLUuy2tRwaQqwSAKBe+wy6i
	 DMYxTGQWJQnuacLPeHX767nC1CanWT2Oy7U3Q0PqYzJMWXUc+uX6L8WvRTuO4MWb7vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSFDVHgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C55606A329
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 09:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSFDVHgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5811F00936;
	Sat, 12 Dec 2026 09:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068984;
	bh=ICw0YwRU7dQe/nySq8zYFSNUnBh+i3DdXFnS6o3q958=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kSFDVHgm4JvETdnW24EzsC44fPhZIW3FRJWZDp5wPqOcY7bWRMZhThVny6QfWwH+a
	 Z1PHXo8KRceisg1VFaNEzeSJxF+Guhfxm1oqEo/tDmlbVfv5zByI0doeZ6mbnnD93e
	 vOs+CAx+sRcJ2fpBE9RGmOSRSmwxrMexYWR2CHARNMx8IF5lZ1n75rDoEObwgs8Upt
	 8ZOcjvv6pLhT01RQsu520YYER3cgvhAGDPNobmic2JF3oQ6tj7Mo8N2oyU0H94er8/
	 v6b0e8haGKeqopN+zjYfEnkrhnKNB4/I9JMn3gFYlxXQQ1zQtBqKJgCf4D7wlPBTLy
	 iPhUmHm+zEJ0g==
Message-ID: <sashiko-outbox-265319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: appletouch: cancel work before disconnecting the
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>
References: <20261212093045.2754188-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:49:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] Input: appletouch: cancel_work_sync() before unregister races
  with atp_open()
- [Low] Input: appletouch: Fixes trailer cites f7214ff4e824 instead of
  5a6eb676d3bc
- [Low] Input: appletouch: commit message misstates atp_close()
  normal-path safety
--

commit 7ad47eb559671cda174193c92d95b47d25ec0069
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

Input: appletouch: cancel work before disconnecting the device

This commit adds cancel_work_sync(&dev->work) to atp_disconnect() after
usb_kill_urb() so that struct atp is not freed while atp_reinit() is
running.

> On the normal close path this cannot happen: input_unregister_device() ma=
kes
> the input core call atp_close() through input_close_device(), and atp_clo=
se()
> does usb_kill_urb() followed by cancel_work_sync().  That call is skipped=
 when
> the input device is inhibited, so with dev->inhibited set the teardown fr=
ees
> struct atp while the work item is still active.

[Severity: Low]
Is this description of why dev->work remains active accurate?

input_inhibit_device() already calls atp_close() when inhibiting an open
device.  The work item can still become active again on both the
inhibited and normal close paths because atp_close() races with a running
atp_reinit().

While atp_geyser_init() runs, dev->urb is unsubmitted, so usb_kill_urb()
in atp_close() returns immediately and atp_reinit() resubmits dev->urb on
the still enabled endpoint.  In atp_disconnect(), that order works only
because usb_unbind_interface() already disabled the endpoints.

[ ... ]

> Fixes: f7214ff4e824 ("[PATCH] USB: add apple usb touchpad driver")

[Severity: Low]
Should this cite 5a6eb676d3bc ("Input: appletouch - improve powersaving
for Geyser3 devices") instead?  The original driver in f7214ff4e824
("[PATCH] USB: add apple usb touchpad driver") predates dev->work and
atp_reinit().

> diff --git a/drivers/input/mouse/appletouch.c b/drivers/input/mouse/apple=
touch.c
> index eebeb57515e1c..e88034c1f3e02 100644
> --- a/drivers/input/mouse/appletouch.c
> +++ b/drivers/input/mouse/appletouch.c
> @@ -934,6 +934,7 @@ static void atp_disconnect(struct usb_interface *ifac=
e)
>  	usb_set_intfdata(iface, NULL);
>  	if (dev) {
>  		usb_kill_urb(dev->urb);
> +		cancel_work_sync(&dev->work);
>  		input_unregister_device(dev->input);
>  		usb_free_coherent(dev->udev, dev->info->datalen,
>  				  dev->data, dev->urb->transfer_dma);

[Severity: Medium]
Can calling cancel_work_sync(&dev->work) before
input_unregister_device(dev->input) race with atp_open() and submit
dev->urb concurrently from two contexts?

While atp_disconnect() waits in cancel_work_sync(), dev->input->going_away
is still false for up to 10 seconds as atp_geyser_init() finishes its
control transfers:

CPU0                  kworker                  CPU1
atp_disconnect()      atp_reinit()
  usb_kill_urb()        atp_geyser_init()
  cancel_work_sync()      (blocks up to 10 s)
                                               input_open_device()
                                                 atp_open()
                        usb_submit_urb(...)      usb_submit_urb(...)
                                               <-- concurrent URB submit

Although usb_unbind_interface() disabled the interrupt endpoint,
ep->enabled is not checked until urb_enqueue().  Before failing with
-ENOENT, both calls race on urb->transfer_flags and map_urb_for_dma(),
risking DMA mapping leaks or double dma_unmap_single() calls.

Calling input_unregister_device(dev->input) before
cancel_work_sync(&dev->work) sets going_away immediately and closes this
window while keeping dev valid for atp_reinit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212093045.2754=
188-1-haojiang@stu.pku.edu.cn?part=3D1
