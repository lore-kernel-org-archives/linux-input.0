Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239277;
	b=n/aHjd80L3MZrO8uZx28jX6xvVzqvdN8uy/bf911iO1zgZBUF9Y0wcv6uYtdjnT50Rhy
	 7sEbnbqh2xy8EEWkDM4g3NJN34QiigaGRNTiTRCzReUrT+A0uVN4obQWB/9NcglNhoE4+
	 AaQw3FOp18ABe+K4QIrRHusdHnj/pDt83lYD/9Ip7hpSHYyBQn8VCHXSrkeOqZ8YXOuQk
	 8MnAU8ZGhmkkv7zAd0Gm6ObaizapY0abpO83B6DwDtwab8eIQ6NM/+xTMPc16PPc5WlLC
	 Ygiqbchd7n+3qun5d3rCEANySqd+ik7TKKZDEbZv8pX5+SIxWLVr/pxUQKybZHsrD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IBLq2RHkWXpzADkw3QuhD7yd6ckUvaNHeraaBAnLh0E=;
	b=JFtY6T2fS8H6L/0jzydVs+Fi5rRV8aqkPbmv2Q//G25wb43r0Mz78Wv1rw1Z+v4xxV7n
	 FQjl96Ghy5Py2k2geLSG3Bi1A1x2aSOed28WfxKu5iTGsk8xXm3fOZQeMeuLSPbIIOR0J
	 oIH+Tvw2qa+bhPDxmST1GrWji9YMVRB1qJAFn6EBBdbssyLL9Sy/WrETkf2xrRo3d/WBc
	 9K1V8ctYT6FNUV791FXK4ZvCOmm+qCgyPG536QUGE736TxMTkS0Wl7zQCAZvTUp/jBroc
	 dfHwuzBFbaP5oi/dA1v9O2cyKTekwXSi2KYOPGSYDuZVSHglcsEe0/4N/+U/pN3Bg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7fPOpiC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5242606A6BC;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7fPOpiC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D1141F01829;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=IBLq2RHkWXpzADkw3QuhD7yd6ckUvaNHeraaBAnLh0E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C7fPOpiCyJC0xOCeVMmRVu2OJzy/J6PLDGQkgrLhqTjT7fvWmqQLLpvLRyyG6B56/
	 +D1tNRvLxfUbu0Pk+tLXnuV4gn36LR8TxmIu3ZxLxrT31W4wxu+VlaClGl4325MZpu
	 6jpFnOhWfkJLeKg4xHy4WABB6cn9jwewNTRkeT1/lCsYgKtgNVQx9LVkfeZxIin7ph
	 fhCDsMX4lOLLyVgehLTacI1YYwu3UKKOntLfbufvIyHiT5aA7B41xwckFa/8d2k2yG
	 s1hSNghSd4Pvi/6w8T3wfWtcdjak8oe85lyNdnHV5IeB06WIvyXGCTT3MzrrHE2wXS
	 O/51dicXOvJMA==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	linux-kernel@vger.kernel.org, Jiri Kosina <jikos@kernel.org>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, stable@vger.kernel.org, linux-input@vger.kernel.org, 
	Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH] HID: hid-lenovo-go: initialize LED pointer and
 completion before sysfs
Message-ID: <20261214-loud-delightful-monkey-3a1b0b@quoll>
References: <20261212150545.3854034-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212150545.3854034-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:05:45 +0800, Yuanfu Xie wrote:
> hid_go_cfg_probe() creates the gamepad configuration attribute group,
> registers the multicolor LED class device and adds the RGB attribute
> group before drvdata.led_cdev is assigned and
> drvdata.send_cmd_complete is initialized. The sysfs files and the LED
> device are usable as soon as the registration calls return, so a
> process that reads a top-level attribute or writes the LED brightness
> in that window reaches the driver callbacks with the fields not set up.
> 
> hid_go_brightness_set() passes drvdata.led_cdev, still NULL, through
> lcdev_to_mccdev() and dereferences mc_cdev->subled_info; with KASAN the
> read is reported at offsetof(struct led_classdev_mc, subled_info), and
> the callback then oopses. mcu_property_out() waits on the all-zero
> drvdata.send_cmd_complete: with CONFIG_DEBUG_LIST and
> CONFIG_BUG_ON_DATA_CORRUPTION the wait ends in "list_add corruption.
> prev is NULL." and a BUG in lib/list_debug.c; without the list checks
> it faults in list_add_tail().
> 
> Assign drvdata.led_cdev and initialize the completion before the first
> registration. Both only reference the static go_cdev_rgb object and the
> global drvdata, so nothing else depends on their old position, and the
> error paths still return directly as before.
> 
> Fixes: d69ccfcbc955 ("HID: hid-lenovo-go: Add Lenovo Legion Go Series HID Driver")
> Fixes: 325262fa1d2e ("HID: hid-lenovo-go: Add RGB LED control interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested in an x86_64 QEMU guest on a v7.3 kernel with KASAN, lockdep,
> DEBUG_LIST, DEBUG_SPINLOCK and BUG_ON_DATA_CORRUPTION, using dummy_hcd
> with a configfs f_hid
> gadget that presents the gamepad interface. An environment stub sets
> the IN endpoint address the driver expects and answers
> hid_hw_output_report() the way the device would; a kprobe holds
> led_classdev_register_ext() in the publish window for 3 s while a
> process on the second CPU reads product_version and writes the LED
> brightness.
> 
> - unmodified driver: 5/5 runs with both triggers inside the window;
>   the read reports spinlock bad magic, "list_add corruption. prev is
>   NULL." and "kernel BUG at lib/list_debug.c:25" with
>   __wait_for_common <- mcu_property_out <- version_product_mcu_show,
>   and the write reports "BUG: KASAN: null-ptr-deref in
>   hid_go_brightness_set" (8-byte read at 0x2c8,
>   offsetof(struct led_classdev_mc, subled_info)).
> 
> - with this patch applied: no report in 3/3 runs; in the two runs that
>   repeated the completion trigger with the matching fixed module, both
>   triggers completed inside the window (the product_version read
>   returns 0, so mcu_property_out() went through the wait; the
>   brightness write succeeds).
> 
> The module builds with no new warnings before and after the patch
> (default and W=1, x86_64). checkpatch --strict is clean. On v7.4-rc6
> (292ac9b693fa) and master b3b75d4f18c4 the order is unchanged and the
> patch applies.
> 
> A reproducer is available privately on request.
> 
>  drivers/hid/hid-lenovo-go.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




