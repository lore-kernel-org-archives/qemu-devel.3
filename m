Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64627606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hHgOqQOW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gWCHFIWm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdkzz-0001er-Lp; Wed, 16 Dec 2026 04:08:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdkzy-0001eb-7K
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:08:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdkzw-0002bJ-0T
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:08:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797412110;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=0omkfm89/SMFwvCU6SYU9eCSF6hEU4gukEd0N8Z5m+E=;
 b=hHgOqQOWJasY9BJQksOcXnAhbwse8ZpHAedMc3cYGqa5yjsKwCK4BxDkH4murDfXCxAsxO
 p5rbYArHLEv1PnO+z/JhEtgaf3mXEW8dCx4phGWBE9697lrYgeI277XWfQeONBccPUA662
 DkGfrxQP0NYOP4O0TmhruqNb8/o20+E=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-354-G1t0qVqmPlCqlSYcVL7Emw-1; Wed, 16 Dec 2026 09:08:28 +0000
X-MC-Unique: G1t0qVqmPlCqlSYcVL7Emw-1
X-Mimecast-MFC-AGG-ID: G1t0qVqmPlCqlSYcVL7Emw_1797412107
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c554260764aso155625066b.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797412107; x=1798016907; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0omkfm89/SMFwvCU6SYU9eCSF6hEU4gukEd0N8Z5m+E=;
 b=gWCHFIWml6/tQTJQvtpqLAXTrvJtTgQvUkiOQSq2SJd6C9+eiPZegFp611syF33w8U
 0eoHLOGm1ggT3oNQmwJlg51jJiL1RYnMElIXK88CxM85AA7srSRls2IupngpbMaB0QrJ
 rGQhOvAyMXaQPc3O6IrQETISKKRgzBC2ACw9zVawclweQ4QfRvOjGN8nH3yZX+mbsBNX
 hJfS1HVd3WVuMhcSDmc+noNWjJ1AbwFFxwywzSE6OkE6ClpWMlANvj9wZRQP383WQoKe
 Vxbd5qKM18jMOttujGyau+QJsY/3G2eQtnPNDZcrcNVoS9PBfI39JMMqAn6ye8C2D8d7
 5tPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797412107; x=1798016907;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0omkfm89/SMFwvCU6SYU9eCSF6hEU4gukEd0N8Z5m+E=;
 b=tCu6klmSk3/9OSi6rpoy4k6Djtqq07v2QfhT8Awm7gAWR7PY4pUEpZd+grnBTwW1rh
 z/EWp9LHTsRQN3Ykf2Z4fgq3+hwRFZTPqIb61mxKvWlCy738jVSwYe/w5eaTvntJquVd
 m/UNlJPYqDoLy6olOPZ+Z/QV2WkIYQcDI6TPYibx9+uBTqRuyoXgKXxG+iOXMzLSQ/vh
 z9UY5s7rE1K7h9pPRImKHDHzSecrsjbAg4pZE2/Omc1iCR63+US1HgjXxIxNcfC8w7tC
 RXR1dblfCE3oHzcBgMpj9Ch9shsW/xS5wIW3FEPEWZCdmhrNuavXVA5gMtD5QTTOEU8j
 6DHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEY/n/PcP1AhhPz6hcNh29wQdKvyWCB0ULrXPtZ/vlu42ZvwCvwLHOx4U3TyQJbDT6scgk1meLqvjtP@nongnu.org
X-Gm-Message-State: AB4q+uGtMrQ/Rhru4KQ5mk+wmSOpyeR2usOaN4p222jqxxEKx4LpUcp2
 TgLQ0j1KjgxRjy7BHRU0zZNJhYCZ3/4TyuWltDQGzTjx7//AyZYfQtV6h/CtiYcH2WOjP1VRRdD
 s5aZh9qsDnuFoxDImwtM4QTR9f3a6OVThSU8j9jtJeP6iYKbjkZAVBWgU
X-Gm-Gg: AZFdTZeqzzcvpjOzsWlk9kdO7LjucEoHyAIwYSnKi/2uJhCA1PBrQsFgy7kmIzeJ3GD
 J1HA/kpPdi4PBHc2AsYsgpLvehsUU9+hXsJrvUfByk0akzAmNuRNsfMk4cPR3viEu2hTXHBNeC9
 AHURsYRhqFgXIMUiixQiewNncgQbG8FDef10SHk9hjPi4dXWmHOThcRr//H/mn3tnIZU7/3ZJsJ
 Fk8QfunblsTtNO25xpgNnmRGVDN7cIQIUzydKFD9GMcsLDxdG7CwX2fND6OkzGTiHCCX/L8zBIO
 rY2kRhJ2JHEQQvHkPSGBfRJiOSktSACRmXvmDdwKS2C1vvGDxNpP+Rlbrw6VQgQpfbp3yxhDhkZ
 336VFhOSXOXSkSKCSZwswfYEqHgGCWYerdxlt7SBkU0aSQa/zfZhF1tc=
X-Received: by 2002:a17:907:60cd:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c5675178840mr117351066b.28.1797412107379; 
 Wed, 16 Dec 2026 01:08:27 -0800 (PST)
X-Received: by 2002:a17:907:60cd:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c5675178840mr117345666b.28.1797412106703; 
 Wed, 16 Dec 2026 01:08:26 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f26a9sm4437079f8f.47.2026.12.16.01.08.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:08:26 -0800 (PST)
Message-ID: <7afc7f63-cb79-4bf0-bdfb-39462c3a001a@redhat.com>
Date: Wed, 16 Dec 2026 10:08:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/15] mem-reentrancy: Allow guards to be linked
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-11-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-11-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> Allow a MemReentrancyGuard to be linked to another one, so that it
> defers to that other guard for the protection.  This is useful for
> cases where we have a device nested inside another, such as for the
> hcd-xhci-pci USB controller (where the XHCIState object is owned by
> the XHCIPciState object) or the virtio-pci devices (where the
> transport is separate from its backend device).  In this kind of
> situation there are two MemReentrancyGuards available, and we
> currently have to be careful that all the code dealing with a guard
> is using the right one, e.g.  by having virtio_bh_io_new_guarded()
> find the transport and use its guard, because it's the transport that
> owns the PCI BAR MemoryRegions, and so that guard is the one that
> will be used for MMIO reads and writes.
> 
> The new link_reentrancy_guard() function allows us to instead link
> the two guards together, so that there's only one engaged_in_io flag,
> and either guard can be used equivalently.  This means that before
> accessing the flag we must always first resolve the guard via
> resolve_reentrancy_guard(), which follows the link to get the
> real guard if necessary.
> 
> The engage/restore API means we will do this following of links
> twice, but this isn't a significant overhead, as it's only a single
> pointer.
> 
> In theory we could permit multiple guards to be linked (and then
> resolve could follow a potentially longer chain of guards), but
> we forbid this via assertions:
>   * we don't know currently of a case where we would require this
>   * it makes unlinking of guards potentially trickier
> We can always add it later if it turns out we need it.
> 
> In this commit we rename the engaged_in_io flag that now must be
> purely an internal one to the engage/restore functions (as otherwise
> handling of the links might be skipped); this helps to ensure that if
> a backport to a stable branch accidentally omitted a necessary
> prequisite then we get a compile failure rather than silent wrong

s/prequisite/prerequisite/

...
> +/**
> + * unlink_reentrancy_guard: Unlink a reentrancy guard
> + * @this: guard to unlink
> + *
> + * Undo the effect of link_reentrancy_gurd(@this, other), so that

s/gurd/guard/

> + * after @other is destroyed, attempts to use @this won't use it.
> + */
> +static inline void unlink_reentrancy_guard(MemReentrancyGuard *this)
> +{
> +    this->other = NULL;
> +}
With the typos fixed:
Reviewed-by: Thomas Huth <thuth@redhat.com>

