Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304050;
	b=h7+Uh5xuDhHPrKKSoT5FZ+LkSrYecmHqPuX/dVAL2m+jBO7tHI9ve+u279640ImrwZ+e
	 fw/ayVlDCXBVOJbXw08UzYQ5KOtxPiSCW1teXg6UgybOPUMGW2dFMUDaPHOV6pbJ85QJL
	 WNYe0+hUEmoyAAetwdzIVDgyXxWMtyD5gPS95ehK8x3GgGUG6CKVGzq5hImlbMALAYroD
	 g6Wy3dCXyMN7NcwYFcu9JhijszDoYoaXPd+SNSJmVOxL403VIiW3iArvvmzsPBlHxwp+p
	 Z+rgQIDTWojain4SyH7GVH0TcszMKWmbgd3hLnpb9WrLnLBkRF/Y9Ug7fVTLuK9m6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304050;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GMh+p4ZlkwHnYwiE/OUM+JqqBKSfc3XP+dzdQd/Bv/M=;
	b=UXF4yDY20SUnuEKbxvEt2P/bL8niMGbE+Hqz+ZwYdrIpmvCQ2ffrPcWeQe7Fv1qrx/M8
	 EIsmyeLn64ba0olPuKgtcvWlshTs0FyZ4kDn2WXgMSYESVbP9XTipzZMzTRoPpDfT47Cl
	 N5nL6rsAborCbfhxc5e/2Lwbcv5pfvmW5+d7vZWhuI91pZyFqkZ8jjRV7NOq9Hy1500L8
	 CSnjcpnwIvse4wx5GhJV/44zgo7DxjJtDSJ43bk7DR+05zfzkY28qMDX7CZfp6ia5wkHw
	 I/Z3dwO09omJrWhi0Q0Y+SjPlhmY9NeTbEo40lhfcwzffgzMUhGxWHSvz4QkNcNLOQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="MXNxB/H8";
	arc=none smtp.remote-ip=91.218.175.22
Received: from mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC93606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MXNxB/H8
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=z8AQR6oFDuZANFQ8im1nK3QikHg9yc5jno45dU5OE7c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797304047; v=1; x=1797908847;
 b=MXNxB/H8EmFEvKGQV05YqQEjTNZ+XzQ3khzSJhhOjOQ1Kt57bEHLYk9UY4xYWzqVoJwRDYu5
 0/JEJt42l+1COKS9uZhAhkWxvukqD+P1pSgcG/PTvgtx3HbpKgWae3KXoNL26sTREnKF7puYFsf
 2q8ShztnxBASFLbD8JIoGLVw=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c26687ff20e17e01;
	Tue, 15 Dec 2026 03:07:27 +0000
X-Mizu-Trace-ID: c26687ff20e17e01
X-Migadu-Flow: FLOW_OUT
Message-ID: <d29a5225-b530-42a2-8d14-1432d4829004@linux.dev>
Date: Tue, 15 Dec 2026 04:07:21 +0100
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
Subject: Re: [PATCH v19 10/20] HID: asus: add support for response curve
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-11-denis.benato@linux.dev>
 <sashiko-outbox-269881@kernel.org>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <sashiko-outbox-269881@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/15/26 04:04, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] HID: asus: ally_set_joystick_resp_curve() sends 0-based
>   joystick selector
> - [Low] HID: asus: enum ally_joystick_side duplicates enum ally_joystick
> --
>
> commit fa8ee4e234f8952e7e76f57e15d1f4c869e21a59
> Author: Denis Benato <denis.benato@linux.dev>
>
> HID: asus: add support for response curve
>
> This patch adds sysfs attributes for configuring the left and right
> joystick response curves on ROG Ally devices and restores the cached
> curves on probe and resume.
>
>> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
>> index 8d4403fbdb3ca..3069a4e1f5c63 100644
>> --- a/drivers/hid/hid-asus.c
>> +++ b/drivers/hid/hid-asus.c
> [ ... ]
>
>> @@ -1709,6 +1725,248 @@ static struct device_attribute dev_attr_right_joystick_anti_deadzone =
>>  static struct device_attribute dev_attr_right_joystick_anti_deadzone_range =
>>  	__ATTR(anti_deadzone_range, 0444, right_joystick_anti_deadzone_range_show, NULL);
>>  
>> +enum ally_joystick_side {
>> +	JOYSTICK_LEFT = 0,
>> +	JOYSTICK_RIGHT,
>> +};
> [Severity: Low]
> Can this reuse enum ally_joystick (ALLY_LEFT_JOYSTICK,
> ALLY_RIGHT_JOYSTICK) already defined earlier in drivers/hid/hid-asus.c
> to index ally_anti_deadzones[]?  enum ally_joystick_side duplicates that
> two-element 0/1 enum for indexing ally_resp_curves[].
>
> [ ... ]
>
>> +static int ally_set_joystick_resp_curve(struct hid_device *hdev,
>> +					enum ally_joystick_side side,
>> +					struct ally_joystick_resp_curve *curve)
>> +{
>> +	const u8 payload[] = {
>> +		side,
>> +		curve->entry_1.move, curve->entry_1.resp,
>> +		curve->entry_2.move, curve->entry_2.resp,
>> +		curve->entry_3.move, curve->entry_3.resp,
>> +		curve->entry_4.move, curve->entry_4.resp
>> +	};
> [Severity: Medium]
> Should payload[0] in CMD_SET_RESP_CURVE use 1-based joystick selectors
> (0x01 for left, 0x02 for right) instead of passing the 0-based
> ally_joystick_side value directly?
>
> JOYSTICK_LEFT is 0 and JOYSTICK_RIGHT is 1 so the enum can index
> ally_resp_curves[], while other ROG Ally 0xD1 MCU selectors are 1-based.
> If the MCU expects 0x01 and 0x02, JOYSTICK_LEFT sends an invalid
> selector (0x00) and JOYSTICK_RIGHT (0x01) programs the left stick.
>
> This affects both sysfs writes and restore in hid_asus_ally_init().
> Mapping the side enum explicitly to the wire byte would decouple C array
> indexing from the hardware protocol.
No. This comment is wrong.

The code here works on my ally, 1-indexing makes the code not working
on a joystick. Stop reporting this.
