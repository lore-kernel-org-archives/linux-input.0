Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592186;
	b=3bmtzDkMnxq0gtqFjb7K4zeSpNgml0jmJvH1LrOCpKIRSM1nPSWKCcYidQp9ho8ouf5+
	 jkXUkYIawhMMyN+gDwT2OxPjkfZGkGM22Tsoza7rtRg7Y1FZ1V/MH+JU3VkSfIMYutVjs
	 lqmSNfwjf5/86Je2KL0nEdKcm7FhmXIes2t/EOgAMhfQkJYL2rZPdTOOR8r8bVI8vy9Vn
	 uQkvbhYwFB5hd7vUkcWPZgl3qm79Y+vcCgZUKH8cK1ZLKbGCLYhw3sUJSPOvC49K4WKbA
	 qtsMoIpFuZzj/RRTteNe7WphY//GNQxQjjMEcxdfF7bCm7fqMQsrxxYAsXu4cssh0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592186;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0m5F+VLVrksQspQsVF3f7rx3PF+pj+rRYo5sO2DDJ2Y=;
	b=10umriNcKFM+6YQbJRPOwOKdUrQhzhXFNUsgU1HBxxxLTuoCvYVb3b5wRDt0gMM/zdCa
	 M8f1Td6/pN4n0o5qHd591RRA2SxbxLoUa2fpfupnLzk2mf3AkewlqvudXCWzqfBvfNKNT
	 FmMBy4sklV4MV/Yv9TQ8/k+WBfgXMS0nrbiZqfzlm5kgXAewdjSq4BjNebaGbiYDcAJUV
	 eEoddS+wBGxCRVNDZjJ/qdWYqUcQ7PLnfHDlVpL4rYQDSW9WtehKDRyNnM8Y6e6eD1Cvq
	 sE5Fr0qGd5/jeKp75Pb1r5hYgvWfV8Yyen7+SwX6Tm2I+v7MmjNGoLIZhCmPIFRKNKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQrON7V4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FF9606A31F;
	Sun,  6 Dec 2026 21:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQrON7V4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D22861F0092B;
	Sun,  6 Dec 2026 21:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592186;
	bh=0m5F+VLVrksQspQsVF3f7rx3PF+pj+rRYo5sO2DDJ2Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OQrON7V4r2FJHAbWgVyIzj4wvmiJ7oA3YwTk4L19Hx5xZMNJCFa9A48+LGlaiSQ0s
	 oAAYrikdl01iNg6pRMhRmFuIyuBORkZkSKke0t/YNiTh0zJuFrNbJghlK6kElbiDrZ
	 R3gLw/NB6R/yDdXNjPhCvBso3dB+MhHGbFegXfN8qRCDSh8LRgibfjQMVr0SjMRtAG
	 1JCZazkcFQNGpl/prCJolXJ422tfvfKLS6vCjSQilsXqCFWDO1Q+730bVNWMsOPEKe
	 3pfmjoOEO+o8mVRaJectgUPp25947hfNXmWTDrb6BKolMyv7qncG4dZQIuqoJKRg6k
	 5eKhJJ4xPGIsg==
Date: Sun, 6 Dec 2026 21:23:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Shan Rizvi <shan@rizvi.nu>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, Chia-Lin Kao <acelan.kao@canonical.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH] HID: sensor-hub: Fix report 17 interval size on Chicony
 04f2:b872
Message-ID: <20261206212300.2d7e0aa0@jic23-hlaptop>
In-Reply-To: <20261203153842.565409-1-shan@rizvi.nu>
References: <20261203153842.565409-1-shan@rizvi.nu>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu,  3 Dec 2026 10:38:42 -0500
Shan Rizvi <shan@rizvi.nu> wrote:

> On the Chicony HP 5MP Camera sensor hub (04f2:b872, bcdDevice 0x1020,
> HP OmniBook X Flip 16 8EA2, BIOS F.07), probing the secondary proximity
> sensor (feature report 17) via iio_info or iio-sensor-proxy stalls
> runtime PM resume for hours.

This is too much detail.

All we really need is that it reports the wrong size and that the symptom
of misaligned parsing is that we get a very wrong timing value leading
to runtime PM stall for hours.

> 
> All byte offsets below include the leading report ID at byte 0. Report
> 17 declares Report Interval (usage 0x030e) and Minimum Report Interval
> (usage 0x0304) as 32-bit fields for a 122-byte report. On the wire,
> GET_REPORT returns 120 bytes: a 16-bit Report Interval at bytes 6..7
> followed immediately by the 32-bit Minimum Report Interval (100 ms) at
> bytes 8..11 and the remaining fields, shifting every subsequent field
> left by two bytes (including Friendly Name and Persistent Unique ID):
> 
>   parsed at declared offsets (bytes 26..57): "P AI SENSOR"
>   actual wire layout         (bytes 24..55): "HP AI SENSOR"
> 
> Because hid-sensor-hub parses Report Interval as 32 bits, the default
> wire bytes (d0 07 64 00) decode as 6,555,600 ms instead of 2000 ms,
> causing in_proximity0_sampling_frequency to read 0.000100 and stalling
> hid-sensor-trigger's runtime PM resume in
> msleep_interruptible(poll_value * 2) for ~3.64 hours. On the write path,
> hid-sensor-hub likewise constructs a 122-byte SET_REPORT with every
> field after Report Interval shifted right by two bytes. Because this
> device exposes working ALS (report 10) and primary proximity (report 1)
> sensors, adding 04f2:b872 to hid_ignore_list would regress working
> sensors.
> 
> Fix report 17's Report Size (32 -> 16) and Logical Maximum
> (0x7fffffff -> 0x0000ffff) in-place in sensor_hub_report_fixup(),
> matching the 1846-byte descriptor and the 18-byte item sequence at
> offset 1553.
> 
> Tested on kernel 7.2.15 with stock hid-sensor-trigger:
> in_proximity0_sampling_frequency reads 0.500000 and round-trips across
> 10, 1, and 0.5 Hz; raw HIDIOCGFEATURE dumps confirm SET_REPORT updates
> bytes 6..7 without altering trailing fields; warm reads of
> in_proximity0_raw return a live value (~212 ms) without stalling
> runtime PM resume. After runtime autosuspend, a raw read can still hit
> the pre-existing 5 s completion timeout in
> sensor_hub_input_attr_get_raw_value() (returning 0), which is a
> separate issue not addressed by this patch. Primary proximity and ALS
> continue working.

Move this bit under the ---  Testing stuff doesn't need to be in the
commit log unless the situation is very unusual and so changed how the
patch was written.  It is useful for review discussion though.


> 
> Link: https://lore.kernel.org/r/179591783777.39.15448655394533903125@rizvi.nu
> Cc: stable@vger.kernel.org
> Signed-off-by: Shan Rizvi <shan@rizvi.nu>
> ---
> Notes:
> - Based on hid.git for-next; runtime-tested on 7.2.15 against stock
>   hid-sensor-trigger.
> - In the linked thread, Srinivas noted he plans to send a generic
>   hid-sensor-trigger poll-interval clamp. Even with trigger-side
>   clamping, report 17 still needs this descriptor fixup so GET_REPORT
>   and SET_REPORT field offsets align.
> - Kept in-kernel in sensor_hub_report_fixup() rather than HID-BPF
>   because probing this sensor can stall runtime PM resume for hours on
>   systems without udev-hid-bpf installed.
>  drivers/hid/hid-ids.h        |  1 +
>  drivers/hid/hid-sensor-hub.c | 28 ++++++++++++++++++++++++++++
>  2 files changed, 29 insertions(+)
> 
> diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> index f841667..a6d84a7 100644
> --- a/drivers/hid/hid-ids.h
> +++ b/drivers/hid/hid-ids.h
> @@ -349,6 +349,7 @@
>  #define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA	0xb824
>  #define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA2	0xb82c
>  #define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA3	0xb882
> +#define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA4	0xb872
>  
>  #define USB_VENDOR_ID_CHUNGHWAT		0x2247
>  #define USB_DEVICE_ID_CHUNGHWAT_MULTITOUCH	0x0001
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 2a7f247..8fdee5a 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -674,6 +674,34 @@ static const __u8 *sensor_hub_report_fixup(struct hid_device *hdev, __u8 *rdesc,
>  		rdesc[917] = rdesc[938] = rdesc[959] = 0xff;
>  	}
>  
> +	/*
> +	 * Chicony HP 5MP Camera (04f2:b872) declares report 17's Report
> +	 * Interval (usage 0x030e) as 32-bit, but firmware sends and expects
> +	 * 16 bits (119-byte feature payload instead of 121). Fix Report Size
> +	 * and Logical Maximum so report 17 matches the wire layout.
> +	 */
> +	if (hdev->vendor == USB_VENDOR_ID_CHICONY &&
> +	    hdev->product == USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA4 &&
> +	    *rsize == 1846) {
> +		static const __u8 report17_interval[] = {
> +			0x0a, 0x0e, 0x03,             /* Usage (Report Interval) */
> +			0x15, 0x00,                   /* Logical Minimum (0) */
> +			0x27, 0xff, 0xff, 0xff, 0x7f, /* Logical Maximum (0x7fffffff) */
> +			0x75, 0x20,                   /* Report Size (32) */
> +			0x95, 0x01,                   /* Report Count (1) */
> +			0x55, 0x00,                   /* Unit Exponent (0) */
> +			0xb1, 0x02,                   /* Feature (Data,Var,Abs) */
> +		};
> +
> +		if (!memcmp(&rdesc[1553], report17_interval,
> +			    sizeof(report17_interval))) {
> +			hid_info(hdev, "fixing up Chicony HP 5MP Camera report 17 interval size\n");
> +			rdesc[1561] = 0x00;
> +			rdesc[1562] = 0x00;
> +			rdesc[1564] = 0x10;
> +		}
> +	}
> +
>  	return rdesc;
>  }
>  
> base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97

