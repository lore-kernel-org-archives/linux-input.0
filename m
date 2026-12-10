Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871543;
	b=tbb07bsvmg707Yw8xAoIPPgvEfzeLhPR8L6SuINPK6Olu4VusjDUN4whRGjXwxAygGrK
	 nj0gnElHprGn8Sb5A8PQSCBdSWOyMRZgVDNntnZ/lb5nAYjon8Zy8ib1XO9wJH5yZg+Kc
	 XNi3drZ0Od2Bw3uDCoW49f3dKyMKSyrTWBJG7dcshohgIyd9R/SiRwtY7m5rSlv6UEev9
	 cIhVgM8/hEFnV3lmJosmzLFMKVAHYCV8HwO/U+KUHrvVaiayvOhcHf6qd0GLQqQ7YKk2a
	 wgIGbWY2WJ+mgiWsRveb80+EyLArTgUJTe9h96gOM2lbBL1QLSPJmox331O/n3NHspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I6cw2k1sKUp/mlKtsEtHM0zmRQpXqGbQZp0YUyNbqVk=;
	b=huDQRYdoyosSUCrmGi5fHdYXXR/8H72cQ1vijiCbWXzg8REZGjDt575jKZkZhtcvja0n
	 EiUQp1yvCvYCIWvXLtAIlz8kcxFghpUv3fEOiUbjo7WNWdOM0VGzvr1A6yjEDpbxhVc72
	 sv7YM4S8eX+kYtu0P5PryYFapqZ6LRSF/Wp321/aZ1z6bqZ7a9tJpn3QXWFFVSJLQ7Wi5
	 igBb7BrZZxjOIWjbTeKxVzhuwuj20ytiaezIUOARxbdg27UgF3TZgDboVeTMtiIkAj9cS
	 07zBunCDnl84W+oJ8aBFJUv15nZewsxmE+3qo3cvESD69J4LVpcswp4yUgkNgQi3Vdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzbMleXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A53606A31A;
	Thu, 10 Dec 2026 02:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzbMleXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840CA1F0092B;
	Thu, 10 Dec 2026 02:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871543;
	bh=I6cw2k1sKUp/mlKtsEtHM0zmRQpXqGbQZp0YUyNbqVk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FzbMleXeMiPr+7ghRQXBWpOiZgGXxRr24UBGd675Yz8soJAL8LOxH1NJ2pBG7/Lp9
	 NYhnMMnXBdKb7uiNJkH5Yj8JZUi1PvFdPss0Ntj8H/apALElmwj5MHpZSyU6NF3KjY
	 tLOoO8gTxSIFWeq0zRuwxH0o3qg1ODeKldxs4+gjkBNswZYU0Td+lSYgNMjdrJUIt0
	 v3QAUTO1n0/dq5PtnmGgqTYbckgS5Br9L3gQgGMvds+maSrA7eWs5/38AKaTRcNVfA
	 uM1OMROb63U9zHAKw4dnxJz+QHB1VAVorI64QdbPzvh/IbKtQIo6iSAzY4iCA8n0Xx
	 GBc7so3K++S3Q==
Date: Thu, 10 Dec 2026 02:58:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: LeVraiArdox <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] HID: hid-sensor-hub: Fix pending buffer race and
 unaligned access
Message-ID: <20261210025856.719953d7@jic23-hlaptop>
In-Reply-To: <20261209185634.144123-2-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
	<20261209185634.144123-2-ardox@axos-project.com>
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

On Wed,  9 Dec 2026 19:56:30 +0100
LeVraiArdox <ardox@axos-project.com> wrote:

> In sensor_hub_input_attr_get_raw_value(), hsdev->pending.raw_data and
> hsdev->pending.raw_size are read and freed without holding data->lock,
> racing against concurrent input reports in sensor_hub_raw_event().
> Additionally, dereferencing raw_data directly as u16/s16/u32 assumes
> natural alignment on a kmalloc'd byte stream.

That needs more information.  For example if the pointer is always to
the start of a kmalloc'd data then ARCH_KMALLOC_MINALIGN sets the alignment
and the smallest that is will be 8 bytes.  So how can it end up not
aligned enough for the usage below?   

> 
> Snapshot and clear the pending buffer pointers under data->lock before
> freeing, protect pending.status clearing in
> sensor_hub_input_attr_read_values(), and use get_unaligned_le16() /
> get_unaligned_le32() to decode multi-byte values safely.
> 
> Signed-off-by: LeVraiArdox <ardox@axos-project.com>
Srinivas already addressed one of them, but I'll add some general comments.

1. Missing Fixes tags. 
2. Two issues == two patches.


> ---
>  drivers/hid/hid-sensor-hub.c | 55 +++++++++++++++++++++++-------------
>  1 file changed, 35 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 6470a290e..1905c1dda 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -12,6 +12,7 @@
>  #include <linux/list.h>
>  #include <linux/hid-sensor-ids.h>
>  #include <linux/hid-sensor-hub.h>
> +#include <linux/unaligned.h>
>  #include "hid-ids.h"
>  
>  #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
> @@ -335,7 +336,9 @@ int sensor_hub_input_attr_read_values(struct hid_sensor_hub_device *hsdev,
>  		else if (cycles < 0)
>  			ret = cycles;
>  
> +		spin_lock_irqsave(&data->lock, flags);
>  		hsdev->pending.status = false;
> +		spin_unlock_irqrestore(&data->lock, flags);
>  	}
>  	mutex_unlock(hsdev->mutex_ptr);
>  
> @@ -375,29 +378,41 @@ int sensor_hub_input_attr_get_raw_value(struct hid_sensor_hub_device *hsdev,
>  	hid_hw_request(hsdev->hdev, report, HID_REQ_GET_REPORT);
>  	mutex_unlock(&data->mutex);
>  	if (flag == SENSOR_HUB_SYNC) {
> +		u8 *raw_buf;
> +		int raw_sz;
> +
>  		wait_for_completion_interruptible_timeout(
>  						&hsdev->pending.ready, HZ*5);
> -		switch (hsdev->pending.raw_size) {
> -		case 1:
> -			if (is_signed)
> -				ret_val = *(s8 *)hsdev->pending.raw_data;
> -			else
> -				ret_val = *(u8 *)hsdev->pending.raw_data;
> -			break;
> -		case 2:
> -			if (is_signed)
> -				ret_val = *(s16 *)hsdev->pending.raw_data;
> -			else
> -				ret_val = *(u16 *)hsdev->pending.raw_data;
> -			break;
> -		case 4:
> -			ret_val = *(u32 *)hsdev->pending.raw_data;
> -			break;
> -		default:
> -			ret_val = 0;
> -		}
> -		kfree(hsdev->pending.raw_data);
> +		spin_lock_irqsave(&data->lock, flags);
> +		raw_buf = hsdev->pending.raw_data;
> +		raw_sz = hsdev->pending.raw_size;
> +		hsdev->pending.raw_data = NULL;
> +		hsdev->pending.raw_size = 0;
>  		hsdev->pending.status = false;
> +		spin_unlock_irqrestore(&data->lock, flags);
> +
> +		if (raw_buf) {
> +			switch (raw_sz) {
> +			case 1:
> +				if (is_signed)
> +					ret_val = *(s8 *)raw_buf;
> +				else
> +					ret_val = *(u8 *)raw_buf;
> +				break;
> +			case 2:
> +				if (is_signed)
> +					ret_val = (s16)get_unaligned_le16(raw_buf);
> +				else
> +					ret_val = get_unaligned_le16(raw_buf);
> +				break;
> +			case 4:
> +				ret_val = get_unaligned_le32(raw_buf);
> +				break;
> +			default:
> +				ret_val = 0;
> +			}
> +			kfree(raw_buf);
> +		}
>  	}
>  	mutex_unlock(hsdev->mutex_ptr);
>  

