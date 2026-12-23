Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988322;
	b=s5DZy0S1EiAvIvWJ34rfshJ/Dc/0xhY7ldlOEPxgpMTegfvGY5mYfxcbO+/nIT7586JD
	 GxVzT3tGXClgIaaxH+eII8Xw+RnkKXShbmz00sEgxlO6O/NdB0oqRXAZzTTjZyjbtHqjZ
	 s6uJXr2Tks8BoBbB+0uwWuTp8S5IKPd10VTNu9BnaEdLZRqorcjX6kkOy8DFjfwubJMJA
	 WWCg4j25thbIKr/szs3UWbkNzN230CkG+O2vcjGie+SnWeZrETUd4S+V48rKPZ6YEz5Hw
	 CqVNetESNusRWzoeuhIO5WqRs6RkjVrQP04jVcODwjL2QZuV85kngFFzr2R3e3QhcvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988322;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=L5h/UoAAeEF+u3MJejMDpjl24xYAiFzmx9D7ilKhcNE=;
	b=deIb+xeuWVBx+WnbgtUXgp1+U0ahgCT4SjHiUlWn1iJvrQhBmnilW2MDJFO/tA4D5JrS
	 tjXJY3AbsjH7hNwIWHJaPWr6zOZei8tmZLlz/SXMqUKlJqZF5Wx1FC7zBg6lWWNl37N/M
	 zCplHEnfd0Uo++XFtOqwSvVn0wNY5m15A77QxZeYXhsjMSjgtyviF9NLl6uyOso9YeVtF
	 i1RUzzg+RrxgTV60uPHyIpbBPIP+62yNeJQKo8Eb/ryxfj9vmEBXL+qQOpbzUAkfep/Rj
	 y4qXImpGqT7Vqu7KO1E0+Bxni6Gon8qv5RlH8UTrmdhNtRSfl4HExjbB7PvfOOsSvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YY6xXet9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D957D606A333;
	Wed, 23 Dec 2026 01:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YY6xXet9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764501F000D9;
	Wed, 23 Dec 2026 01:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988322;
	bh=L5h/UoAAeEF+u3MJejMDpjl24xYAiFzmx9D7ilKhcNE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YY6xXet9VezR9R+PTya24LyYBmZU4ZcD8CrMnzHGefjJtsEwaWEVip0GzcVXMK6ix
	 WAzfwE5+0qSDv9yrHZPJwIpEQBeDLyhAXfsk9scdPtA+2Zc+ziuygsaTK5ew2jAnqU
	 qwJMF009tZswyCuS5jPNvl24OEIs/APSMpqRU7ZXI6ZlalsXmJfSQqY0gkLGAxITMe
	 qyhI4k6LzYhBWVrBGLrmXJCjLyCU9iC5aZBkmV+pWJRlXWitcaWvvSZzttPy0aY4XX
	 s2zvwqkEq/hdahtG5xcTosubD/4yfZ4sPvDL+9dHQuak0WLcDFbakvm0oV6Nmwr81Q
	 NNv/LYm1jBXBg==
Content-Type: multipart/mixed; boundary="===============1322323738398905479=="
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c0c7c6c95628f8a67e006fb2a448d4606fe109ecbfab1dbaf91652ad3b7ff916@mail.kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-12-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-12-dae7bfb60e48@kernel.org>
Subject: Re: [PATCH 12/20] HID: bpf: keep the registration reference until hid_bpf_unreg()
From: bot+bpf-ci@kernel.org
To: bentiss@kernel.org,jikos@kernel.org,ast@kernel.org,shuah@kernel.org
Cc: yfzhang23@stu.pku.edu.cn,rhkrqnwk98@gmail.com,xmei5@asu.edu,yassine.ouamer@proton.me,linux-kernel@vger.kernel.org,linux-input@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,bentiss@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 01:12:00 +0000 (UTC)

--===============1322323738398905479==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> HID: bpf: keep the registration reference until hid_bpf_unreg()

TL;DR:
- Possible use-after-free: with CONFIG_HID=m and HID_BPF=y, the registration
  reference may outlive hid.ko, so the final hid_put_device() could run freed
  hid_device_release()
- Commit message wrongly cites hidraw as precedent

> HID: bpf: keep the registration reference until hid_bpf_unreg()
>
> hid_bpf_reg() takes a reference on the device for the registration, but
> __hid_bpf_ops_destroy_device() drops it, and clears ops->hdev to tell
> hid_bpf_unreg() it doesn't have to. Both sides are racing on that
> reference.
> Let the registration keep its reference until hid_bpf_unreg(), like any
> other user of the device: hid_destroy_device() only marks the device
> destroyed, which keeps the programs from running and from being
> attached, and hid_bpf_unreg() always unlinks its program and drops the
> reference. A destroyed device stays allocated, off the bus, until its
> programs are detached, as it does for an open hidraw node. It isn't
> reprobed when its report descriptor fixup goes away.

Does an open hidraw node keep the hid_device allocated?  hidraw takes no
get_device() reference on hidraw->hid, and hidraw_disconnect()->drop_ref()
only clears hidraw->exist and keeps struct hidraw, not the hid_device, until
the last close.

An open hidraw file pins hid.ko through hidraw_ops.owner, while a HID-BPF
registration pins only the hid_device (see below).  Could the sentence be
corrected so it does not cite hidraw as precedent?  The HID-BPF context from
hid_bpf_allocate_context() or the debugfs events file seem closer examples
of holders that keep the hid_device allocated after hid_destroy_device().

> diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c
> --- a/drivers/hid/bpf/hid_bpf_struct_ops.c
> +++ b/drivers/hid/bpf/hid_bpf_struct_ops.c

[ ... ]

> @@ -254,24 +254,20 @@ static void hid_bpf_unreg(void *kdata, struct bpf_link *link)
>
>  	hdev = ops->hdev;
>
> -	/* check if __hid_bpf_ops_destroy_device() has been called */
>  	if (!hdev)
>  		return;
>
>  	mutex_lock(&hdev->bpf.prog_list_lock);
>
> -	if (!ops->hdev) {
> -		mutex_unlock(&hdev->bpf.prog_list_lock);
> -		return;
> -	}
> -
>  	list_del_rcu(&ops->list);
>  	synchronize_srcu(&hdev->bpf.srcu);
>  	ops->hdev = NULL;
>
> -	reconnect = hdev->bpf.rdesc_ops == ops;
> -	if (reconnect)
> +	if (hdev->bpf.rdesc_ops == ops) {
>  		hdev->bpf.rdesc_ops = NULL;
> +		/* no need to reprobe a device which is going away */
> +		reconnect = !hdev->bpf.destroyed;
> +	}
>
>  	mutex_unlock(&hdev->bpf.prog_list_lock);
>
[ ... ]
> 	if (reconnect)
> 		hid_bpf_reconnect(hdev);
>
> 	hid_put_device(hdev);
> }

Can the final hid_put_device() here run hid_device_release() after hid.ko
has been unloaded?

CONFIG_HID_BPF is a bool inside "if HID", so CONFIG_HID=m with
CONFIG_HID_BPF=y is a valid configuration.  The struct_ops code is then
built in, but hid_allocate_device() in the hid module sets:

    hdev->dev.release = hid_device_release;
    hdev->dev.bus = &hid_bus_type;

and hid_device_release() -> hiddev_free() are module text.

The registration does not pin hid.ko.  bpf_hid_bpf_ops.owner is THIS_MODULE
of built-in code, which is NULL, and the struct_ops map only takes a module
reference for module BTF.  hid_exit() only clears hid_ops and calls
bus_unregister(&hid_bus_type); it does not wait for hid_device objects that
are already off the bus.

Roughly:

1. Attach a HID-BPF struct_ops to a uhid device and keep the link pinned or
   open.
2. Close /dev/uhid: uhid_dev_destroy() -> hid_destroy_device() sets
   bpf.destroyed, device_del()s the device and drops the allocation
   reference.  The registration reference keeps hdev allocated.
3. rmmod uhid hid-generic hid.  This succeeds because nothing pins hid.ko.
4. Unpin or close the link: bpf_struct_ops_map_link_dealloc() ->
   hid_bpf_unreg() -> hid_put_device() -> put_device() -> device_release()
   -> dev->release(dev), which calls hid_device_release() in freed module
   memory.

Before this patch, __hid_bpf_ops_destroy_device() dropped the registration
references inside hid_destroy_device(), so no registration could hold a
hid_device past it.  The other holders that outlive hid_destroy_device()
either pin hid.ko through their file_operations, or, like the context from
hid_bpf_allocate_context(), last only for one program run.

Would taking a reference on hid_ops->owner while a registration holds a
device, or having hid_exit() refuse or drain while registrations still hold
devices, address this?  No later commit in the series appears to add either.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51210592659
--===============1322323738398905479==--
