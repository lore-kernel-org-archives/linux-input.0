Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988326;
	b=tv29h2t4h9mxxDiw2ioNO64HP1bI/lojkj2rjVfNQWU6z3+cxZ3GtYJOGK4azSVY2FX9
	 kuXY13csK8/UNwhWZrmD3TnxrOjpgTJuKX9o1l8Ijow04riSCzO10rwUHoOrGgD6v4pwo
	 jBA8E7LyzR960WtmNvc0PuEPZ4zIVznyOi3+ZuzS2g3cLnxtzvEfD4NHmjG0g2rj8MLHr
	 L0iGjgl+D2KKN07I//BIzjaQ/OHHthP5Dvq/Wqxgk0U4weeGx3Fzk2in3PYiEB7Ez9h9K
	 o6Ub3rQsk/boHIZ6DOAo1MTgdzf+MvwjRYC9Q56jUS/pOHJUmp40m0EJyUAXSeF/DVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988326;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=1jhNwbaBpadDxhrf4K6Vwbv1xBksEBtzIN/2NO56VOY=;
	b=O+A7PRfU3ScrxdwI/xAbEYczqZ3cfajM2Kp6J8Pkud09Y6J7keOKnmedDDzULmsUySyw
	 CATWuHu51PwloqsnsWv/aS3MnDE+3dNuqwnNEyQLxfmXj9gaYRpZK8l/4kJP3+3Aebo3+
	 +TH4zI/nsKAb5g162nw6InMQ69VuYlVhUmLBtFsB056vppO0kxkJwGvHb0Qtv4pxNVcCQ
	 gzdSPMiIz3zMwsTK2ai5D6lGPZTVafcHVht+nKNyFqD3ALO21IK+ff4m+8kNrcd9ug5cA
	 cp3nIKPycNmMkEDJoJ/cFThdV8wEwvX+de7q0yXL9AW83iThys03K6G3WH8WilMowwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0yyTjO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A47B606A33D;
	Wed, 23 Dec 2026 01:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0yyTjO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45B451F000DA;
	Wed, 23 Dec 2026 01:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988326;
	bh=1jhNwbaBpadDxhrf4K6Vwbv1xBksEBtzIN/2NO56VOY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=M0yyTjO5mH5TdaJOyxfetbgWuDlkctCuMqyuTLVD4yvu4HX/5njHqOS6mh4JXYeT5
	 +lGKPAVS+cyo/z3sk+tuUQIjH473PIGxk6jOO2wTCrJM8fM7yd8oUBjs9OmC6xduu9
	 fbApzIXvH8XuVbTn46cNqPjXsEJsSGs0BLZHT1Aj7+R8uAhVY5nZNV6z68eojxE/9s
	 a8ubYW73y6ojLpZm0nDJjXERoVyFuVd3sx4ycDpfbso5hhtyWE5LmyoshP7YA7aDaF
	 QDoXkxFTH/E6tifs4Ctjqtyr4+hC4IG39of2KodtNwH5AFHwwmBxv1dXOUhcv+RTwa
	 gYo4BKGCVFKMA==
Content-Type: multipart/mixed; boundary="===============8646980545882186274=="
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <86593c66269171868ec074eb6067ff0d85493e5d5dae30e303347924af383941@mail.kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-7-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-7-dae7bfb60e48@kernel.org>
Subject: Re: [PATCH 07/20] HID: bpf: walk prog_list under hdev->bpf.srcu in device events
From: bot+bpf-ci@kernel.org
To: bentiss@kernel.org,jikos@kernel.org,ast@kernel.org,shuah@kernel.org
Cc: yfzhang23@stu.pku.edu.cn,rhkrqnwk98@gmail.com,xmei5@asu.edu,yassine.ouamer@proton.me,linux-kernel@vger.kernel.org,linux-input@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,bentiss@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 01:12:04 +0000 (UTC)

--===============8646980545882186274==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> HID: bpf: walk prog_list under hdev->bpf.srcu in device events

TL;DR: Walking prog_list under hdev->bpf.srcu may race with struct_ops map
free after the device is destroyed, risking a use-after-free of freed ops; a
later patch fixes it, so ordering or backporting alone may leave the window
open.

> diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
> --- a/drivers/hid/bpf/hid_bpf_dispatch.c
> +++ b/drivers/hid/bpf/hid_bpf_dispatch.c

[ ... ]

> @@ -35,12 +35,14 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
>  	u32 allocated_data;
>  	int ret;
>  
> -	if (unlikely(hdev->bpf.destroyed))
> -		return ERR_PTR(-ENODEV);
> -
>  	if (type >= HID_REPORT_TYPES)
>  		return ERR_PTR(-EINVAL);
>  
> +	/* hid_bpf_unreg() and hid_bpf_destroy_device() wait for us */
> +	guard(srcu)(&hdev->bpf.srcu);
> +	if (unlikely(hdev->bpf.destroyed))
> +		return ERR_PTR(-ENODEV);
> +

Is the comment above accurate at this commit?  Once
hid_bpf_destroy_device() has run, __hid_bpf_ops_destroy_device() leaves
every ops on hdev->bpf.prog_list and only sets e->hdev = NULL.  After that,
hid_bpf_unreg() returns early:

	hdev = ops->hdev;
	/* check if __hid_bpf_ops_destroy_device() has been called */
	if (!hdev)
		return;

so it never reaches list_del_rcu() or synchronize_srcu().  The caller then
does bpf_map_put(), and the struct_ops map is freed after
call_rcu_tasks_trace().  e is &st_map->kvalue.data, so that memory is the
ops itself.  That grace period does not wait for hdev->bpf.srcu readers.

Before this patch the walk ran under rcu_read_lock(), so the map free
waited for it.  Now it can race like this on a CONFIG_PREEMPT_RCU kernel:

CPU0 (hidp session kthread)
hid_input_report()
  __hid_input_report()
    dispatch_hid_bpf_device_event()
      guard(srcu)(&hdev->bpf.srcu);
      /* walking prog_list, preempted after a program returns */

CPU1
hidp_session_remove()
  hid_destroy_device()
    hid_bpf_destroy_device()
      /* sets destroyed and ops->hdev = NULL, then synchronize_srcu()
         blocks on CPU0 */

CPU2 (userspace closes the struct_ops link)
hid_bpf_unreg()
  /* returns early since ops->hdev == NULL */
bpf_map_put()
  /* RCU tasks trace grace period completes, st_map and the trampoline
     image are freed */

CPU0 then reads e->list.next from freed st_map memory, or loads
e->hid_device_event and calls into the freed trampoline image.

Can this walk touch freed ops memory?

[ ... ]

> @@ -634,15 +633,17 @@ int hid_bpf_connect_device(struct hid_device *hdev)
>  {
>  	bool need_to_allocate = false;
>  	struct hid_bpf_ops *e;
> +	int idx;
>  
> -	rcu_read_lock();
> -	list_for_each_entry_rcu(e, &hdev->bpf.prog_list, list) {
> +	idx = srcu_read_lock(&hdev->bpf.srcu);
> +	list_for_each_entry_srcu(e, &hdev->bpf.prog_list, list,
> +				 srcu_read_lock_held(&hdev->bpf.srcu)) {

hid_bpf_connect_device() does not check destroyed, so it looks like it has
the same exposure if a probe runs between hid_bpf_destroy_device() and
device_del().

The problem is fixed later in the series by 33b948198d12 ("HID: bpf: keep
the registration reference until hid_bpf_unreg()"), which removes the early
return so that hid_bpf_unreg() always does list_del_rcu() and
synchronize_srcu(), and stops clearing ops->hdev in
__hid_bpf_ops_destroy_device().  Applying this patch without 33b948198d12,
for example as a stable backport selected by its Fixes: tag, leaves the
window open.  Should the two commits be kept together, or should
33b948198d12 come first?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51210592659
--===============8646980545882186274==--
