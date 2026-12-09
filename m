Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.76.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805739;
	b=4ZsUEW9SJIzDlnYAhWyAOr68Fp6G/tFbfVy6Jy0whj6TuX9f+ryVM6kYQIF+BibxCp1B
	 pBRzwbg6yWQIKPTK58p2lQec2TcLgzqSkSnML16iNr9m9inUEpEFgJgCtb03g/s16IVfp
	 PNiPYy0Cu1bPRELT2q2HfDwa5nB2Upkv1RUVVmOLEJf5TfOPvhO70AWT11VlgYcxEDF0y
	 M/OqJ3ZJA0/RC5sot+iwEKZmmI98520zuWGydmaAqVbYrLrJ+mADs9jeHgY93IxhvxHp8
	 kyK3QYGd0/SHkAvCGHevFR/XRVcJvrOtpf/5CAxYfVjVr2ab1kDnlH64YCsuP1B09Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805739;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=b6v2DXv9XafOrEGWUk2iOBZNwWspT5zGJT3xk03aBzE=;
	b=UM49Yi6ID59AKzsQdqVDnsWJtUoK/m9VM1RL2S/GU1TZSZeC9WxPijAQRcJA1fv+uBMk
	 4VLrcxeWmqGPjN2VIYvn2wzJzPJH6XZHp8b+lMMWVz/Y4tiGh/uek2BsE2wXmbJXia1ww
	 1UVgAQi9J+29uxkZHRk+ue8dmOuYjc15s3lCI3Rbrlb+98bZCQi2z2B7YtX9fTjl0Irk5
	 JoRqNvJp75OvJrjbMBPXRUHuBO2gueUzr3/GgGaqyWex/ckzq/b38p4AfezlnihuDdJfd
	 TGvBHqqJCgZvkn4JlDos1UosYRD1zqMB98Mzgr4JIdwa/fZVh80tiZMOdr1hPbxtCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ynnk.dev;
	spf=pass smtp.mailfrom=ynnk.dev;
	dkim=pass header.d=ynnk.dev header.i=@ynnk.dev header.a=rsa-sha256 header.s=sig1 header.b=rssz8aAs;
	arc=none smtp.remote-ip=57.103.76.192
Received: from outbound.st.icloud.com (st-2006i-snip4-1.eps.apple.com [57.103.76.192])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D53606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 08:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ynnk.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ynnk.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ynnk.dev header.i=@ynnk.dev header.a=rsa-sha256 header.s=sig1 header.b=rssz8aAs
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-2 (Postfix) with ESMTPS id F27D21800212;
	Wed, 09 Dec 2026 08:42:14 +0000 (UTC)
X-ICL-RepId: 01a259f7-b1db-7a49-b61e-7acc89411c8d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ynnk.dev; s=sig1; t=1796805737; x=1828341737; bh=b6v2DXv9XafOrEGWUk2iOBZNwWspT5zGJT3xk03aBzE=; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme; b=rssz8aAsEmFRH4fy/9fNfZJ6IgM5L8s+/hwc3J1UxvG9qYBf+8i6/28CajxZzDKy95nOqaCWKBZmV+eqdOi649HD8aPcYfuhytyanzGpeyDgqfdH4ZxR740nA3E5wSq2P8H4pKQ/6kxGU6ZXldY6D3BqC6MqeDuA7yFCrOX0YyrpfHOEiRUJArMRSMibiv95wxRv1FKzMNQSBhr51iZ9shCkOMhAhugsKWTiLV7Q/Ws/OA2soOQxtbNGMBRzZAKyytC9Za1cPeDuuQ7M4cjk3akEF95EKArsyjP5TYECrcBwW4qJA3xiEorlc0Tk8rW8tHIVNDH4e7owocwjqb4kaA==
mail-alias-created-date: 1686161252489
Received: from [172.20.10.5] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-2 (Postfix) with ESMTPSA id 5FC9D18001F1;
	Wed, 09 Dec 2026 08:42:13 +0000 (UTC)
Message-ID: <a1f8e36e-244e-49f8-a5d6-f75b303521a9@ynnk.dev>
Date: Wed, 9 Dec 2026 09:42:10 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] HID: usbhid: drop pending output reports in usbhid_stop()
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261127084612.222563-1-mail@ynnk.dev>
Content-Language: en-US
From: =?UTF-8?Q?Yannick_M=C3=BCller?= <mail@ynnk.dev>
In-Reply-To: <20261127084612.222563-1-mail@ynnk.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX0ATmAFTHFpmm
 YPb9bsfI2j5qkY8okel6l/BNQIYsJ625vQvyp7uwwf+GldU3joxqLfljLV9jBKotwTicRAoxs+1
 Mwu2PQoYCNoHsyGMH30nOxgtHGMT4jg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX7r7eYlB8vT28
 55tlCS5qZ/000E6NZO3SKAYJbKaZkxai9IuUZAnHF4A6jTeDrVAhvQ6DW/ZaQbCd9jRPS6wJ9CW
 MQkZwXDlppx3/l+FDIXekOKh1u1WDbqd37t+fYRkC92GmTlTbWVcPArPxWSoQzjJC0syYswTkqS
 HhE5J0m36fmzhWjAj/22tnnq0RfhSbRejLOZa6FTgKJxojZoIQybf44uNzqb8N//m+HJnqNCGpv
 ttcLpZS953U2NNoojnie3CkPHrHkcILKeZnbx+aZyF66kt75A3uqSzMy3HfkN/Zm5qvLITTsl7B
 xJAKXPUNYVl33nJ9Z5WeAGofHpIMmMfT0P/JlWjU6Byhk2sbEj5NcsilizvTKU=
X-Proofpoint-ORIG-GUID: EoR3LM6oSvzQAC3cFZePUPhJba-gzoSB
X-Authority-Info-Out: v=2.4 cv=af70Dhot c=1 sm=1 tr=0 ts=6b191467
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=ip1r3hEevcMRvXd7E94j:22 a=VwQbUJbxAAAA:8 a=U3BZ_gzio7nATIchoPIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: EoR3LM6oSvzQAC3cFZePUPhJba-gzoSB
X-JNJ: AAAAAAABtDZt3xCUscCCy/kKKD0l/i3eVMiwC8h/Wy9z+/E4xo9ZcFqjQlvwRKD3UnudGD
 PshRjbtRpLjGvlH42ymZ+qPbzComVVzYekVjPcz5JaQw8teVUFQ8eMdk0JNMLz/FhrYfI1
 i4a6lhI568Jt8gSUSXWk6INK54rBtnpFSY6F5kgCxLCNiZmjosEWs1LjzIfve61gaHb6Io
 InsJDHbFtprenWAUyX3XydbiGHoJBqEc4/iIZodxGcpqQ6whb4m+ZwtzuYcQM/wneMlOK/
 eU0qFcZosP2sRA8YtFD+9Q8SZStDjj+LA7W7U/+1c2WyhJhKPh3+4iS9gIymF8cz/F2Uls
 zuV40GCnNMmRz+kHuZuxz38UrJO14qp8X45eHbXv22bDnxrA0TxAxaIKmBM9+mhpeX3jg/
 CuJi41EsZseJH+H2bH0IrveHsjicO5I7Rwlt40QjRsyiOuNvKi854f+Vq2AsL7enC+v0Fm
 YpazbdGFoVdwJid9zI2vWqClkV6W3bMKdh22kiu1CMyqDkAGrOcCDk4fNdUrGZXxCWIb6Q
 1b5IzbLm6N1yZuNq1PSRqw3tvr9bnWkAEibLdcnJ9Sxy2ZR7HwFTQKSqCWvz/tvwRfqPyj
 BwDaRLBGM4aHHwm3LioM4R/VfZ6thQeoc95vO1w54VrzA0w4HWa6UTZr11ewHSrjKy8R+y
 SmUbuXU40gbJ7uS9OrFYhYIAmQy4dhHnARp6d/k7TSWShk6ACXM0Otki6ENQcRnNU9FyNs
 gwfO2Hw1teZNk9BKyxfEHElJdMPidI1eC7PsjhkWpFQlfgnxnqVkyaX51AiB06EAu4D/An
 c7/UL4IdbIrsubN5B4DkWmo7olToIQmGcEFDSqm6YwHZ9z805fJ28uYMPfulmWQaOJ7+1X
 DiuTuPrpLw41keXQnYXAryI+6UoVh2comGTOtIT2i7fEISXv0o7ohi2y6KA25r92dfKPqF
 KugWlw9jyXB3nc8hm/JGkKiR4qK9cwbnEjDPTlZVNLFWu9Hr5mAVyQb53UYz+FwV7aLiZJ
 zpJYsNQxHFfmY+1IPubhbFfHaIsfX1RTwaFcy3uApKKinDmsh9frIPAhqO47k5BeW5OgVJ
 nREwR7WIiYy1t5eRogHZ/D/8IZnJ+VieosQjFpPb0wOL1t/ZJxarjcw2NHkyBSZp1d3z8i
 QjAoZIItRryOBrJBviDLcO1RaBTFZUYB4pBtVBIwBSTpMqI2GkabRDpP2t2LDpxOii9Cjx
 HcSJlxhcN4Q35QRfsuCXZab8p0w=

Hey All,

I wanted to follow up on this, as I haven't received a response yet. Is 
there anything else needed from my side for this patch, such as 
additional information or a PoC of the issue?

If so, please let me know!

Thanks a lot.

Best,
Yannick

On 11/27/26 9:45 AM, Yannick Müller wrote:
> Each entry of the queue (usbhid->out[]) points to the
> struct hid_report it was built from. The queue lives in struct
> usbhid_device, which exists as long as usbhid is bound to the USB
> interface. The reports only live as long as one HID driver binding:
> hid_device_remove() frees them with hid_close_report() right after the
> driver has stopped the device.
> 
> usbhid_stop() empties the control queue but not the output queue, and
> usbhid_start() does not reset it. Output reports that are still queued
> when the HID driver is unbound, for example because the device has not
> completed its interrupt-OUT transfers, therefore survive a rebind. The
> first output report after the next usbhid_start() restarts the queue at
> the old tail. hid_submit_out() then reads the stale report which
> at this point has already been freed resulting in a use-after-free.
> 
> Drain the output queue in usbhid_stop() along with the control queue.
> Make hid_irq_out() leave outtail alone when the queue is already empty,
> so that the completion of the URB killed right afterwards cannot move
> outtail past outhead.
> 
> Fixes: a7197c2e4120 ("HID: Handle driver-specific device descriptor in core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yannick Müller <mail@ynnk.dev>
> ---
>   drivers/hid/usbhid/hid-core.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hid/usbhid/hid-core.c b/drivers/hid/usbhid/hid-core.c
> index d7cf2b56e117..af92192fca05 100644
> --- a/drivers/hid/usbhid/hid-core.c
> +++ b/drivers/hid/usbhid/hid-core.c
> @@ -452,7 +452,7 @@ static void hid_irq_out(struct urb *urb)
>   
>   	if (unplug) {
>   		usbhid->outtail = usbhid->outhead;
> -	} else {
> +	} else if (usbhid->outhead != usbhid->outtail) {
>   		usbhid->outtail = (usbhid->outtail + 1) & (HID_OUTPUT_FIFO_SIZE - 1);
>   
>   		if (usbhid->outhead != usbhid->outtail &&
> @@ -1260,6 +1260,12 @@ static void usbhid_stop(struct hid_device *hid)
>   		usbhid->ctrltail = (usbhid->ctrltail + 1) &
>   			(HID_CONTROL_FIFO_SIZE - 1);
>   	}
> +	while (usbhid->outtail != usbhid->outhead) {
> +		kfree(usbhid->out[usbhid->outtail].raw_report);
> +		usbhid->out[usbhid->outtail].raw_report = NULL;
> +		usbhid->outtail = (usbhid->outtail + 1) &
> +			(HID_OUTPUT_FIFO_SIZE - 1);
> +	}
>   	spin_unlock_irq(&usbhid->lock);
>   
>   	usb_kill_urb(usbhid->urbin);
> 
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48

