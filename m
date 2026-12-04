Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9DC606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BnSPxgve;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dYhrmCTY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZV7k-0007oW-UP; Fri, 04 Dec 2026 10:23:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZV7j-0007o7-Lm
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:22:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZV7i-0002jN-54
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:22:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796397777;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=e5LC6Jg1cBEnRPWSwWWh4na82mk8vavRfTQJCIqs3xY=;
 b=BnSPxgveBLyRWTD0qh+9KlX1EDoDab/kQCnszMkhy/L56P4W7sdtQN8j+lLj2lBdHlKFiX
 hZP9f3wNFgQc20bOhO73IJwLvtEOqjP2pOg8n18exuT5dbDLBrmIVf+2vjWOJPTdCATp+h
 DSKOVswPa8MtNGAb9C5dSeJPCuiB3Jk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-688-OHeag_1cOg6Tm3WOCsCk_g-1; Fri, 4 Dec 2026 15:22:54 +0000
X-MC-Unique: OHeag_1cOg6Tm3WOCsCk_g-1
X-Mimecast-MFC-AGG-ID: OHeag_1cOg6Tm3WOCsCk_g_1796397773
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4ba01393800so6837025e9.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796397773; x=1797002573; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=e5LC6Jg1cBEnRPWSwWWh4na82mk8vavRfTQJCIqs3xY=;
 b=dYhrmCTYWE7Wj0Dh5UOPC5zNl9+ME172nGRFuZpB1BCOOnfKi3gNRncDoAn6/Zyb4p
 6xdHCzFc9oCYgphMbcfg0YnHBnOlToRsIZDZhGEHu4kmybyTylCR2p8rZZo9gHcXr3+3
 KtvZ2VqD2NNmoS7sLNYNtJIHZFP9yE+7Fe7qR91piGn5qU+ZD8Q69xLDmUYROY9uYJKF
 3YJ7sr4zNGino128QIuA8tTu2SqY4F6AO4lUGs+Jkn05T8Qr+xQskrYf2Ms3FEFKx0zt
 tjmw500b4qMJxEbcCQOAzmsVnzMamgiHeyvMKOoRft7hYU+s6ZdUlF9Bv+IcVtyBaTG5
 Nneg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796397773; x=1797002573;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e5LC6Jg1cBEnRPWSwWWh4na82mk8vavRfTQJCIqs3xY=;
 b=R+mmA3+j4+sjuM68K3/IFAq3fHTtcUJJM8R/eelGWgrf5AAI7Yn8LbcSXqjzFnyFft
 Nx0oL+4n5nqBdq9qtNmW/QL+5AwB2bQW1V55ghtVl3GG3we2fMk5nlFo2DaqW5mCGMYW
 t0Qc0zKpAzUlWGclxxcxniub1GxeCYIABugiZ4LtqbZcXQmmbCA/VBmsnpf+SdGL4+hz
 19rKKBJo+xwrW6ko4bvnuDc2o6BIj12m4pmEnglR9wCqeqS8iAkNBe/CNLtAzYa4c6xt
 DK+RsnT0t7KdQBJGETHfFNsawj+qvIvCMz1yeh3u0I8ONOBSI66XrwVPQi2NUHz8BQ0S
 fFfw==
X-Forwarded-Encrypted: i=1;
 AL+hErEKjwgyiJ7MHLjJP8Kzeg6Gchi9s6TFR7nXIcnx6gShe1+3kys/6UQUryy3Dh/PPY/bEqyEkKU0SKQJ@nongnu.org
X-Gm-Message-State: APuU4Z877i3Y/y/oLWUWblJRpmvRbht05X9GciXIpzYw5Hd0KSJyF4J4
 uHpuNKiGkl0YyF+EMjdeDs8bR629qUZ4a3vQsPp53q8FcRnue39hXwm1YiMOAvs0viCLikn6dSC
 DpEoeGkGUcWMXdpPsm+zzquVfKnO1csg0fJSHXFpHYsI+8N9WDx3NvYzm
X-Gm-Gg: AZFdTZe2FNCXYBfEjW4V8aJ3mAO8L+j3Z9Wv14jv6CzqTzVulYxPyCPztDwalEm2AjB
 oUxtD5Nw9mmp3B4dimrJ+ewuc4qHorvF6kkaDBvnVQm1UvCOwUsSURYUOcgnIcxB6SF2a/AVayM
 0HHP7jF+Y5jfELgtPZVX1Zvmra+6r+fNFET0Ptr4+6eCJyAICNcDTQ/ZKQOfjeen5cokCQ3D6K8
 CG3/3uminQ28sm2rB/XEET1wTqXbVxxmOuGt8EuYU9B5nDWbuswPNEc7+rRYe8SZkdbTwopoELL
 8BVbA6+/oswwHBfUjW8FgG+KlIKiqAl33QFCLoB1AKNhZ/JmJCvbWayR2qILOCCV+dtDUDj6LXW
 KF1V+svK8Tlxjubt46Tt3GMzYWD7nrjo9cMqYAzQMqNXz
X-Received: by 2002:a05:600c:34c1:b0:4bb:c483:ec9c with SMTP id
 5b1f17b1804b1-4bbeb6fc0cbmr49801695e9.1.1796397773020; 
 Fri, 04 Dec 2026 07:22:53 -0800 (PST)
X-Received: by 2002:a05:600c:34c1:b0:4bb:c483:ec9c with SMTP id
 5b1f17b1804b1-4bbeb6fc0cbmr49801125e9.1.1796397772627; 
 Fri, 04 Dec 2026 07:22:52 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792besm156986955e9.4.2026.12.04.07.22.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:22:52 -0800 (PST)
Message-ID: <9469d851-d409-4c5b-9cc3-e36592527a0e@redhat.com>
Date: Fri, 4 Dec 2026 16:22:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/6] util/qemu-timer: Add MemRentrancyGuard to
 timer_{init,new}_full()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-4-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 xsFNBFH7eUwBEACzyOXKU+5Pcs6wNpKzrlJwzRl3VGZt95VCdb+FgoU9g11m7FWcOafrVRwU
 yYkTm9+7zBUc0sW5AuPGR/dp3pSLX/yFWsA/UB4nJsHqgDvDU7BImSeiTrnpMOTXb7Arw2a2
 4CflIyFqjCpfDM4MuTmzTjXq4Uov1giGE9X6viNo1pxyEpd7PanlKNnf4PqEQp06X4IgUacW
 tSGj6Gcns1bCuHV8OPWLkf4hkRnu8hdL6i60Yxz4E6TqlrpxsfYwLXgEeswPHOA6Mn4Cso9O
 0lewVYfFfsmokfAVMKWzOl1Sr0KGI5T9CpmRfAiSHpthhHWnECcJFwl72NTi6kUcUzG4se81
 O6n9d/kTj7pzTmBdfwuOZ0YUSqcqs0W+l1NcASSYZQaDoD3/SLk+nqVeCBB4OnYOGhgmIHNW
 0CwMRO/GK+20alxzk//V9GmIM2ACElbfF8+Uug3pqiHkVnKqM7W9/S1NH2qmxB6zMiJUHlTH
 gnVeZX0dgH27mzstcF786uPcdEqS0KJuxh2kk5IvUSL3Qn3ZgmgdxBMyCPciD/1cb7/Ahazr
 3ThHQXSHXkH/aDXdfLsKVuwDzHLVSkdSnZdt5HHh75/NFHxwaTlydgfHmFFwodK8y/TjyiGZ
 zg2Kje38xnz8zKn9iesFBCcONXS7txENTzX0z80WKBhK+XSFJwARAQABzR5UaG9tYXMgSHV0
 aCA8dGh1dGhAcmVkaGF0LmNvbT7CwXgEEwECACIFAlVgX6oCGwMGCwkIBwMCBhUIAgkKCwQW
 AgMBAh4BAheAAAoJEC7Z13T+cC21EbIP/ii9cvT2HHGbFRl8HqGT6+7Wkb+XLMqJBMAIGiQK
 QIP3xk1HPTsLfVG0ao4hy/oYkGNOP8+ubLnZen6Yq3zAFiMhQ44lvgigDYJo3Ve59gfe99KX
 EbtB+X95ODARkq0McR6OAsPNJ7gpEUzfkQUUJTXRDQXfG/FX303Gvk+YU0spm2tsIKPl6AmV
 1CegDljzjycyfJbk418MQmMu2T82kjrkEofUO2a24ed3VGC0/Uz//XCR2ZTo+vBoBUQl41BD
 eFFtoCSrzo3yPFS+w5fkH9NT8ChdpSlbNS32NhYQhJtr9zjWyFRf0Zk+T/1P7ECn6gTEkp5k
 ofFIA4MFBc/fXbaDRtBmPB0N9pqTFApIUI4vuFPPO0JDrII9dLwZ6lO9EKiwuVlvr1wwzsgq
 zJTPBU3qHaUO4d/8G+gD7AL/6T4zi8Jo/GmjBsnYaTzbm94lf0CjXjsOX3seMhaE6WAZOQQG
 tZHAO1kAPWpaxne+wtgMKthyPLNwelLf+xzGvrIKvLX6QuLoWMnWldu22z2ICVnLQChlR9d6
 WW8QFEpo/FK7omuS8KvvopFcOOdlbFMM8Y/8vBgVMSsK6fsYUhruny/PahprPbYGiNIhKqz7
 UvgyZVl4pBFjTaz/SbimTk210vIlkDyy1WuS8Zsn0htv4+jQPgo9rqFE4mipJjy/iboDzsFN
 BFH7eUwBEAC2nzfUeeI8dv0C4qrfCPze6NkryUflEut9WwHhfXCLjtvCjnoGqFelH/PE9NF4
 4VPSCdvD1SSmFVzu6T9qWdcwMSaC+e7G/z0/AhBfqTeosAF5XvKQlAb9ZPkdDr7YN0a1XDfa
 +NgA+JZB4ROyBZFFAwNHT+HCnyzy0v9Sh3BgJJwfpXHH2l3LfncvV8rgFv0bvdr70U+On2XH
 5bApOyW1WpIG5KPJlDdzcQTyptOJ1dnEHfwnABEfzI3dNf63rlxsGouX/NFRRRNqkdClQR3K
 gCwciaXfZ7ir7fF0u1N2UuLsWA8Ei1JrNypk+MRxhbvdQC4tyZCZ8mVDk+QOK6pyK2f4rMf/
 WmqxNTtAVmNuZIwnJdjRMMSs4W4w6N/bRvpqtykSqx7VXcgqtv6eqoDZrNuhGbekQA0sAnCJ
 VPArerAZGArm63o39me/bRUQeQVSxEBmg66yshF9HkcUPGVeC4B0TPwz+HFcVhheo6hoJjLq
 knFOPLRj+0h+ZL+D0GenyqD3CyuyeTT5dGcNU9qT74bdSr20k/CklvI7S9yoQje8BeQAHtdV
 cvO8XCLrpGuw9SgOS7OP5oI26a0548M4KldAY+kqX6XVphEw3/6U1KTf7WxW5zYLTtadjISB
 X9xsRWSU+Yqs3C7oN5TIPSoj9tXMoxZkCIHWvnqGwZ7JhwARAQABwsFfBBgBAgAJBQJR+3lM
 AhsMAAoJEC7Z13T+cC21hPAQAIsBL9MdGpdEpvXs9CYrBkd6tS9mbaSWj6XBDfA1AEdQkBOn
 ZH1Qt7HJesk+qNSnLv6+jP4VwqK5AFMrKJ6IjE7jqgzGxtcZnvSjeDGPF1h2CKZQPpTw890k
 fy18AvgFHkVk2Oylyexw3aOBsXg6ukN44vIFqPoc+YSU0+0QIdYJp/XFsgWxnFIMYwDpxSHS
 5fdDxUjsk3UBHZx+IhFjs2siVZi5wnHIqM7eK9abr2cK2weInTBwXwqVWjsXZ4tq5+jQrwDK
 cvxIcwXdUTLGxc4/Z/VRH1PZSvfQxdxMGmNTGaXVNfdFZjm4fz0mz+OUi6AHC4CZpwnsliGV
 ODqwX8Y1zic9viSTbKS01ZNp175POyWViUk9qisPZB7ypfSIVSEULrL347qY/hm9ahhqmn17
 Ng255syASv3ehvX7iwWDfzXbA0/TVaqwa1YIkec+/8miicV0zMP9siRcYQkyTqSzaTFBBmqD
 oiT+z+/E59qj/EKfyce3sbC9XLjXv3mHMrq1tKX4G7IJGnS989E/fg6crv6NHae9Ckm7+lSs
 IQu4bBP2GxiRQ+NV3iV/KU3ebMRzqIC//DCOxzQNFNJAKldPe/bKZMCxEqtVoRkuJtNdp/5a
 yXFZ6TfE1hGKrDBYAm4vrnZ4CXFSBDllL59cFFOJCkn4Xboj/aVxxJxF30bn
In-Reply-To: <20261204131946.2175006-4-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Typo in the subject, there is an "e" missing in MemRentrancyGuard

Am 04.12.26 um 14:19 schrieb Peter Maydell:
...
> diff --git a/include/qemu/timer.h b/include/qemu/timer.h
> index 11bcc3f0d36..1287682de61 100644
> --- a/include/qemu/timer.h
> +++ b/include/qemu/timer.h
> @@ -394,6 +394,8 @@ int64_t timerlistgroup_deadline_ns(QEMUTimerListGroup *tlg);
>    * @attributes: 0, or one or more OR'ed QEMU_TIMER_ATTR_<id> values
>    * @cb: the callback to be called when the timer expires
>    * @opaque: the opaque pointer to be passed to the callback
> + * @reentrancy_guard: A guard set when entering @cb to prevent
> + *    device-rentrancy issues. Optional; NULL for no guard.

Again, one "e" missing in "device-rentrancy".

Apart from those two nits, patch looks fine to me:

Reviewed-by: Thomas Huth <thuth@redhat.com>

