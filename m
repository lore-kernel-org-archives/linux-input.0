Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249936;
	b=IaNx/vjUPc7ANEx1ycZjkLa027wQx5JcGbBsSxYZR/q6Kl29NG6E+zNcrqg6wmRJMLAU
	 mqwl4jrGjKcTDi0F00FSaDXdAdaKVBYmOMpJAW6QvV6tmCLAWRG8sYss/PM96+ntTmc/z
	 V4v7mWdy9PTy6liktd/lNDvQn1JDEMZxMKTTNYDiFki653zBr+eN4wdEFXn74XhyarG2w
	 FBFrWrohhuEBA7qD2L6VlOn5a1jA7A35U50k847uvAsmbOdTkECI+9xWwT70aFdreDZIk
	 CmWM1pfMck/dpTTtr6T6FRC7QUjrkboPynzkZ1BwyAy1MGan5kgjt6NIcrxWsBktXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249936;
	h=DMARC-Filter:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=+S1/+e9eB3u9VitGjf+LxZPWQImNNHIGJIxojASDZzI=;
	b=flLiSS/wfK4m86yvP4ffIdKU3OAZJdM0E4sy3rEe6u0lH/YkOl+XFRp5ZWdpAtKDo9BI
	 Of4qpWx5M4u7lXC6nVjc/dpiwWZETMG2tqUOyvly7Rh3Dpl6Q+fHLxK2ybgzef0wZALwj
	 6oY01jc0ONFdCnBcx0+wz87O61gBCKeCzYCt/RnmIADFzob6WNai2OpSSju2CwR602J0f
	 RvATN51LDEIiVZu81k922eS1A5UhSKch+wGZRb92284Tqmon3pU4WhJt/E11jveCQMFqj
	 GS+GriZ+c2W8WyoSI4vDqMdRWnZgrdAot65e7oQuTlS0ONPzYcUPgXFDOmdhup5GKLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=M4Zau2rW;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E268B606A327;
	Mon, 14 Dec 2026 12:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E268B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=M4Zau2rW
Received: from smtpclient.apple (unknown [223.104.41.144])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70db365c1;
	Mon, 14 Dec 2026 20:05:29 +0800 (GMT+08:00)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] HID: hid-lenovo-go: initialize LED pointer and completion
 before sysfs
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261214-cinnamon-gorilla-of-champagne-3d6d1b@quoll>
Date: Mon, 14 Dec 2026 20:05:18 +0800
Cc: Benjamin Tissoires <bentiss@kernel.org>,
 Mark Pearson <mpearson-lenovo@squebb.ca>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 stable@vger.kernel.org,
 Jiri Kosina <jikos@kernel.org>,
 linux-kernel@vger.kernel.org,
 linux-input@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <869EE421-313F-468D-8F14-869776F61816@stu.pku.edu.cn>
References: <20261212150344.3844351-1-yuanfuxie@stu.pku.edu.cn>
 <20261214-cinnamon-gorilla-of-champagne-3d6d1b@quoll>
To: Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa274718f3203a1kunm86c40cf619ef99
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkpMVh1DQ0keGEgdS0MfH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVU9KVUpPT1lXWRYaDxIVHRRZQVlPS0hVQkJJTk
	tVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=M4Zau2rWNNuPS6RZO/ymjAuZ2oiTLEDFL7sgj/PfkEhpENlHqjcY+vWxJ36wEDobRxcbpg1pGsTABQDeSzwuOvDFKrPqmMbI7WdF5DEcqP7kR9fvladBwLgtyc55wrOdue7jSL7d5NK4+eyL5YQzGqIFK8Cc5QKKSGUanUWVHXY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=+S1/+e9eB3u9VitGjf+LxZPWQImNNHIGJIxojASDZzI=;
	h=date:mime-version:subject:message-id:from;



> On Dec 14, 2026, at 17:07, Krzysztof Kozlowski <krzk@kernel.org> =
wrote:
>=20
>=20
> On Sat, 12 Dec 2026 23:03:43 +0800, Yuanfu Xie wrote:
>> hid_go_cfg_probe() creates the gamepad configuration attribute group,
>> registers the multicolor LED class device and adds the RGB attribute
>> group before drvdata.led_cdev is assigned and
>> drvdata.send_cmd_complete is initialized. The sysfs files and the LED
>> device are usable as soon as the registration calls return, so a
>> process that reads a top-level attribute or writes the LED brightness
>> in that window reaches the driver callbacks with the fields not set =
up.
>>=20
>> hid_go_brightness_set() passes drvdata.led_cdev, still NULL, through
>> lcdev_to_mccdev() and dereferences mc_cdev->subled_info; with KASAN =
the
>> read is reported at offsetof(struct led_classdev_mc, subled_info), =
and
>> the callback then oopses. mcu_property_out() waits on the all-zero
>> drvdata.send_cmd_complete: with CONFIG_DEBUG_LIST and
>> CONFIG_BUG_ON_DATA_CORRUPTION the wait ends in "list_add corruption.
>> prev is NULL." and a BUG in lib/list_debug.c; without the list checks
>> it faults in list_add_tail().
>>=20
>> Assign drvdata.led_cdev and initialize the completion before the =
first
>> registration. Both only reference the static go_cdev_rgb object and =
the
>> global drvdata, so nothing else depends on their old position, and =
the
>> error paths still return directly as before.
>>=20
>> Fixes: d69ccfcbc955 ("HID: hid-lenovo-go: Add Lenovo Legion Go Series =
HID Driver")
>> Fixes: 325262fa1d2e ("HID: hid-lenovo-go: Add RGB LED control =
interface")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>> ---
>>=20
>> Tested in an x86_64 QEMU guest on a v7.3 kernel with KASAN, lockdep,
>> DEBUG_LIST, DEBUG_SPINLOCK and BUG_ON_DATA_CORRUPTION, using =
dummy_hcd
>> with a configfs f_hid
>> gadget that presents the gamepad interface. An environment stub sets
>> the IN endpoint address the driver expects and answers
>> hid_hw_output_report() the way the device would; a kprobe holds
>> led_classdev_register_ext() in the publish window for 3 s while a
>> process on the second CPU reads product_version and writes the LED
>> brightness.
>>=20
>> - unmodified driver: 5/5 runs with both triggers inside the window;
>>  the read reports spinlock bad magic, "list_add corruption. prev is
>>  NULL." and "kernel BUG at lib/list_debug.c:25" with
>>  __wait_for_common <- mcu_property_out <- version_product_mcu_show,
>>  and the write reports "BUG: KASAN: null-ptr-deref in
>>  hid_go_brightness_set" (8-byte read at 0x2c8,
>>  offsetof(struct led_classdev_mc, subled_info)).
>>=20
>> - with this patch applied: no report in 3/3 runs; in the two runs =
that
>>  repeated the completion trigger with the matching fixed module, both
>>  triggers completed inside the window (the product_version read
>>  returns 0, so mcu_property_out() went through the wait; the
>>  brightness write succeeds).
>>=20
>> The module builds with no new warnings before and after the patch
>> (default and W=3D1, x86_64). checkpatch --strict is clean. On =
v7.4-rc6
>> (292ac9b693fa) and master b3b75d4f18c4 the order is unchanged and the
>> patch applies.
>>=20
>> A reproducer is available privately on request.
>>=20
>> drivers/hid/hid-lenovo-go.c | 6 ++----
>> 1 file changed, 2 insertions(+), 4 deletions(-)
>>=20
>=20
> You sent multiple independent patches, to multiple independent
> subsystems. The amount of these patches clearly suggest this was
> AI generated and most likely not tested.
>=20
> More importantly, you sent all this work without properly organizing
> relevant patches into patchsets. This makes reviewing difficult
> and might cause multiple reviewers to address the same issue.
> Replying to the entire set is impossible and requires handling each
> patch independently, instead of applying or discarding the set.
> Maintainers also won't see the bigger picture of your work. Quite
> worrying.
>=20
> Please read kernel documentation BEFORE posting more work. It will
> explain you how to identify subsystems, how to organize your work per
> subsystem (so a patchset grouping multiple patches with a short cover
> letter), how to document the issue discovery method and what was
> or was not tested.
>=20
> It looks like you are doing the same approach as infamous last try =
from vulab.
> To remind: some maintainers marked everything from vulab as spam. =
Lesson to
> learn for you (my expectation was that you should NOT repeat known and =
obvious
> mistakes, but clearly doing any homework before posting thousands of =
emails is
> too much to ask).
>=20
> Best regards,
> Krzysztof

Hi Krzysztof,

To avoid adding further noise to the lists, I am replying once here to
your feedback across these threads.

Thank you for the candid feedback, and I apologize for the disruption
and review burden caused by sending many standalone patches across
subsystems in a short time.

I will stop posting new patches right away and re-read the kernel
documentation on organizing related patches into a series per subsystem
with a cover letter, and on documenting the discovery method and testing
status, before sending anything further.

To be transparent about how this work was done and tested:
- The issues were found via static analysis of probe/init ordering
  (with automated tooling assistance), followed by manual code review.
- For drivers that could be exercised in QEMU with a debug kernel, we
  reproduced the window dynamically and verified the patches in QEMU
  only, without real hardware testing.
- For drivers without a QEMU model (including vt8500lcdfb and
  exynos5422-dmc), the patches were compile-tested only and were not
  runtime- or hardware-tested.

That limitation should have been stated more clearly upfront, and
related patches should have been grouped into a series per subsystem
rather than sent individually.

If you prefer to drop these patches for now, I understand and will
follow the proper process going forward.

Best regards,
Yuanfu Xie

