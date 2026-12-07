Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4092E606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MVwjGCLb;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=akLwvzfM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabR5-0002Cc-6q; Mon, 07 Dec 2026 11:19:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xabR4-0002CN-13
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:19:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xabR1-00023h-Sl
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:19:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796660365;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=Vj2rsW2DUsLvBKJDdKgyc9sk5dVMMEmUff8bgpznW7Q=;
 b=MVwjGCLbU1SLSh4p8TajsTQh22SL3h/s06p9fXSJDvKZcPjnaQnjqowrS97P9agdQ5mjtw
 ZDDNr5WAduXb3rvkn2nUmQWcjWLMMSCmNwhai4hpCMR8B8kYNLshh+QFG6s0u0z40YmCrP
 batn47tzebRFBtrRDTK49FLNJkkwVQI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-338-oCEiLhnPPN-vBQFwNXSvyw-1; Mon, 7 Dec 2026 16:19:23 +0000
X-MC-Unique: oCEiLhnPPN-vBQFwNXSvyw-1
X-Mimecast-MFC-AGG-ID: oCEiLhnPPN-vBQFwNXSvyw_1796660362
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4a68703d177so2085692f8f.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796660362; x=1797265162; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Vj2rsW2DUsLvBKJDdKgyc9sk5dVMMEmUff8bgpznW7Q=;
 b=akLwvzfMLN58kJ2vzWacj/ChTttE60/g9KAeCQOJs26bsD+FisQyZW+eT8WKy/lOSi
 suqb8mXYE8i+mw/9Yq8kbRvrMCsk+dqcFmjYwfvBzs3TSYBspA+diigdMCVrwE3MdmSh
 VJI8UBV8TIAhQDXwknHFUScFdGF4yF5qO5F6NVlSkRfFLQvDkTcTu6ofLY7kmu+0v5hh
 06mjTMEIbE6589cFagelJfUNLZP/5T9CwPuYQzUaCRxm5EVxZAEHLWW5FvfOZcHz/sEs
 V1NVrKz6M2jS5eG53c2rEDlXQ/FDl9Ol/iHZxkgbVz2wipJ2dgRZxbDCjIFbJUs6u6wd
 2vQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660362; x=1797265162;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vj2rsW2DUsLvBKJDdKgyc9sk5dVMMEmUff8bgpznW7Q=;
 b=ABr2xXWrStjyZCpqwj+pR3VCcaF+ovW6uoreBCnxi9fOQQLkbDteIqxhKPbeuhj5X6
 PZbQA4XZ5c7PKyV1H0v62WfBd4a/ENIw8D9vmjSOmhC9tWOvu4E14cRoXT86ZJuW/Aln
 XlXfnDNE3K9w67ROM4GUIoBgrgmOzvlOkz42J2gb1YhWPtokv8LCFNHf2SfE9gYXAMuz
 auQ1VKj0NdL+DDlWDH82yY1sub2EEHb1q3RJLyBHcAiQ0OuWStDeRzRWMgvUSjeR5SCx
 B5CsGgaBAWG1tif4oD6IWMLiSG8eVSdDgCUvEd0UwmW8g8wWv/qtLZ9mzohjgGZt04wR
 PQQg==
X-Forwarded-Encrypted: i=1;
 AL+hErFtmLxnle1gIL1ZY3THkVwwnXC+vE9qyyaqMlf6W1+xzwGF7iOWVTaH5HCKH/OMl9n9dntvtLqaZpQx@nongnu.org
X-Gm-Message-State: AB4q+uHyA8lTUl65kx0bPjfAcljwOWq7Svnpcq0899oBzIJE0ZIraIrO
 R1W88VWrYMEAjkPTckumS7GWg+vZF94nZ5RQeftLWitpoKtTF7I52Vc83IMeOO3edC2r/fwUM23
 bi46zQVmbgLtTpFldmx5QNNmZvPXKbgTB/EdLLFi3ux951Ef0RaLRDd1L0LS0fknTao4=
X-Gm-Gg: AZFdTZd0YMWWXxZBXUd8veMrN1Ekijy2Y9APRlP4/0uVwB9z8/7GhdfhTW0BtxqrG38
 Na//MQtGY8p0FDgFuNWeJ+OuIMLC1sr7XFjbgeBJdRWr77srJ1R+IyTN4cB7I59QmMRZWpt+/ku
 2c+mlphS7qGJ/5WnsqAJz9vQK0AwUCfvNc9NCSoNkVBhgRfGa6AIfzP/S+HXZj0B5IEM5WT/Ec/
 Q1AH/LTVJMEAVI7ven8KBDACNVQa3RReZOsqPduckdTA1PbfFArEj/nWuhVZ+YGqajQc/Q7XCUJ
 tydSIDaQsqOslHUwndrT0Hdo1WD3jaZFjaGlbNnJjU9dslAauJnKwd36ezpNHW/012MBk1qVF8o
 zzR6rLgArBxX9XRsADxOJxf2c7/9EHhQ7XUfZG7uCYd+YXjeUD8dDAq8YnFSMlhnhvgR3JYcBbG
 zAne5ow3jd2T7G
X-Received: by 2002:a05:6000:4020:b0:4ce:4963:cbe0 with SMTP id
 ffacd0b85a97d-4d1e8611eadmr22770973f8f.19.1796660361680; 
 Mon, 07 Dec 2026 08:19:21 -0800 (PST)
X-Received: by 2002:a05:6000:4020:b0:4ce:4963:cbe0 with SMTP id
 ffacd0b85a97d-4d1e8611eadmr22770925f8f.19.1796660361334; 
 Mon, 07 Dec 2026 08:19:21 -0800 (PST)
Received: from ?IPV6:2a01:599:b0d:9893:aa31:da40:56b4:f50c?
 ([2a01:599:b0d:9893:aa31:da40:56b4:f50c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm26840546f8f.39.2026.12.07.08.19.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 08:19:20 -0800 (PST)
Message-ID: <9420e29e-a0a8-4cc2-8aeb-b5ed23f016bf@redhat.com>
Date: Mon, 7 Dec 2026 17:19:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/usb: reject a transfer whose direction contradicts its
 endpoint
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Shubham Antil <shubham@octane.security>
References: <20261204145121.2291106-1-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204145121.2291106-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 15:51 schrieb Peter Maydell:
> From: Shubham Antil <shubham@octane.security>
> 
> A non-control USB endpoint is unidirectional, so the token direction of a
> data transfer must agree with the direction of the endpoint object it is
> delivered to.  Every host controller derives both from the same source and
> so preserves this -- except xHCI, which takes the transfer direction from
> the endpoint *type* (EP_TYPE, hw/usb/hcd-xhci.c:xhci_setup_packet()) but
> selects the endpoint *object* from the EPID *parity* (xhci_epid_to_usbep()),
> and never checks that the two agree.
> 
> A guest can therefore configure an endpoint context whose EP_TYPE says IN at
> an even (OUT) EPID -- e.g. the usb-uas command pipe -- post an IN Transfer
> TRB and ring the doorbell.  The resulting IN packet is delivered to an OUT
> endpoint handler.  A device model whose handler copies a local buffer to the
> guest as its first action then discloses uninitialized host (QEMU process)
> stack to the guest; with usb-uas this leaks a live image pointer and defeats
> QEMU's ASLR.  hw/usb/dev-uas.c (uas_iu) and hw/usb/dev-mtp.c (container) are
> both reachable this way, and any future device with the same shape would be
> too.
> 
> Fix it once in the USB core, where every HCD's transfer converges:
> usb_handle_packet() already has the packet and its endpoint object in hand,
> so reject a non-control transfer whose pid does not match the endpoint
> direction (as usb_ep_get() assigned it).  This closes the class for every
> HCD and every device rather than per-sink.  The check is a no-op for all
> other HCDs, which fetch the endpoint with the very pid they then transfer
> (ehci/uhci/ohci/dwc2/xen-usb), so ep->pid == p->pid always holds there; only
> the xHCI mismatch is rejected, reported as a guest error and stalled rather
> than aborting QEMU.
> 
> 
> Cc: qemu-stable@nongnu.org
> Reported-by: Octane Security (https://octane.security)
> Fixes: CVE-2026-144984
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4192
> Signed-off-by: Shubham Antil <shubham@octane.security>
> [PMM: Cut an excessively verbose comment down to size]
> Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/usb/core.c | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)
> 
> diff --git a/hw/usb/core.c b/hw/usb/core.c
> index 43653c26cae..ac71dd9deca 100644
> --- a/hw/usb/core.c
> +++ b/hw/usb/core.c
> @@ -439,6 +439,21 @@ void usb_handle_packet(USBDevice *dev, USBPacket *p)
>       assert(dev->state == USB_STATE_DEFAULT);
>       usb_packet_check_state(p, USB_PACKET_SETUP);
>   
> +    /*
> +     * A non-control endpoint is unidirectional, so a data transfer
> +     * must match the direction of the endpoint object it targets. For
> +     * some host controllers this mismatch is impossible, but for xHCI
> +     * in particular it can happen.
> +     */
> +    if (p->ep->nr != 0 && p->ep->pid != p->pid) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "usb: %s token delivered to ep #%d which is %s\n",
> +                      p->pid == USB_TOKEN_IN ? "IN" : "OUT", p->ep->nr,
> +                      p->ep->pid == USB_TOKEN_IN ? "IN-only" : "OUT-only");
> +        p->status = USB_RET_STALL;
> +        return;
> +    }
Reviewed-by: Thomas Huth <thuth@redhat.com>

