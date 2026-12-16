Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DDC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ao5tYUo1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=evcZkSQB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdoag-0005g7-Aq; Wed, 16 Dec 2026 07:58:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdoae-0005dj-Sh
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:58:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdoad-0001ev-6V
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:58:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797425917;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=+i6hPyIWZpatSW1bYyhxIKJqXCcbtTG0iFOYj36H73c=;
 b=ao5tYUo1qWxobruA9YzdYE7hleGFT0rRXwtMBQHRsXRJIy7YhDQuPiYqiagq8un2zXmYsc
 sJp3XdN5byoD+rq/8TAxP1gYJ7zxw7Ki7QwtUZ7a4sXlcmMLAjrDqLsf2Y26oN1W72eDqE
 tKYmwOZSU+rGfRF3SOl3A+f8eTQsIxo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-22-Q-Vreo-rOUCHllPACVs5lQ-1; Wed, 16 Dec 2026 12:58:35 +0000
X-MC-Unique: Q-Vreo-rOUCHllPACVs5lQ-1
X-Mimecast-MFC-AGG-ID: Q-Vreo-rOUCHllPACVs5lQ_1797425914
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4e4e1376c6fso1286795f8f.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 04:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797425914; x=1798030714; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+i6hPyIWZpatSW1bYyhxIKJqXCcbtTG0iFOYj36H73c=;
 b=evcZkSQBCmVfrUhkZ42r5gLSMbuBizxMNG488U4VQ8XyTWM5312U49c1PWreMCS4yF
 dnqh3Bm7z1ocsIGz59q430KncKUudQ3QYm1U3AZ0OfUpidqjQVtJlwaHo85jS6b6VSkW
 oVN3PVWEe3oV3nR/chqKl6zpSqsiK8v5/6o22phg9rIKZ+EKuqB0u1SCnf0Qf96zwjjC
 dwVKTE3WgfN4Z5zcKwbFQ/HgO0oIZOpjWOql57O1AuWwlaT8Mq1j9qHk9ZtVHnpsygvn
 tqfDOmP3cmcZvKC+SY5YjOCAeDv0ccKutfy0hpN6eB6CRMhGhFZGASXwilHrO58+LKQS
 KHBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797425914; x=1798030714;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+i6hPyIWZpatSW1bYyhxIKJqXCcbtTG0iFOYj36H73c=;
 b=lpS8GbCJ3mDKNSCOq3XVJfQd3ozi/iZOzskQKUTM1b8iZqhLv52oRSd/WoC5v/8C6y
 ZfKAcby7jswYF2OXtJ3yI/EZNc2+e7OfOX9nCTzqWencJnhGfkdZmdq52Ywca262lCWC
 TXjn/uziWPeOpFYE3KvBo50SDpZxVaF4wXajWBmbUpvmS5dwMbwOzZAqvDRYa0xw87QQ
 met5CsInpNSg0HYIb8dcWcp8CgSB1uC+cbDySP/9wwb+lRf1kV+0BbyIFnOZ326PW1ww
 SSmB2E/LqASD19Z6qAIjNGvJpP8tlGQ0iyz9IEfImQFFFcE2Cmhp2ziXg0TjINJiNx2i
 V8bA==
X-Gm-Message-State: AB4q+uGhzs/yTl3AK/+u2LImV6DCgyMVqWKj8JSzxTe9SHCB2J2Fy1p5
 C1/KAA5tzE2Pr3ybWdqvNXGobI45iIyC08EUGHfiIpIXqG1DMdM30JipG3nZDzKVkaBzEt7kbcc
 148bwXIDWqiDzCBjT8Jwn8LawWcMVPzCVAQlJmNUxubonX3/H1aCwmOKs
X-Gm-Gg: AZFdTZcS6VYmeSf19MG/4rArZm1gvtSJPseSUgUDMBMW6pbh0bDr+Ajr5+V9415EPHL
 aUOcxN6rBTdRe9ySSq0Lw0ksr501SoZbEDAPmWjOq4eSMp5Q7osFvB/Xa89SSibYM1DgAvyHYLT
 gZcqmq/P/tNxacq5A0XDdPwo0wH9e4/Zop7Y/J3aenELUihI63MfgTekBZ5wp84w6ChJi5zNB2y
 NH85hzf7dA1jfv9J8mU5zSQucJWIA6IXAglEZ5wpbvUG/80B6LY7SQfP0ZEic9yAXGmvHCrND+B
 xPs+jFSq5s5stcAnbGU8/Y4Zl6pVnd7BS/uP/cenlH0Iph7dTjDY0ZLRhgOK4sInT1Ne9lWt4r4
 6yUJEyhgpzKxZkENr9FbgZdGmrMZo6WG7BaHi5XSDvczgHVa/p8WezFs=
X-Received: by 2002:a05:600c:4454:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bd92e614d6mr53847115e9.25.1797425914194; 
 Wed, 16 Dec 2026 04:58:34 -0800 (PST)
X-Received: by 2002:a05:600c:4454:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bd92e614d6mr53846775e9.25.1797425913798; 
 Wed, 16 Dec 2026 04:58:33 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9348ec04sm41775725e9.4.2026.12.16.04.58.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 04:58:33 -0800 (PST)
Message-ID: <a0fd9b49-7b06-4ccb-bd13-b61f9f3ec9dc@redhat.com>
Date: Wed, 16 Dec 2026 13:58:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/15] hw/virtio: Link transport and backend
 MemReentrancyGuards
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-12-peter.maydell@linaro.org>
 <4191e258-066c-41f6-a4c6-f5283c4a1092@redhat.com>
 <CAFEAcA8NJ5+0=5kmDaSchBCo303Ex1OhzR=GJ=2DRnBiyzh4Mw@mail.gmail.com>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <CAFEAcA8NJ5+0=5kmDaSchBCo303Ex1OhzR=GJ=2DRnBiyzh4Mw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 16.12.26 um 13:46 schrieb Peter Maydell:
> On Wed, 16 Dec 2026 at 09:42, Thomas Huth <thuth@redhat.com> wrote:
>>
>> Am 15.12.26 um 20:06 schrieb Peter Maydell:
>>> A virtio device has two guards: one in the backend device itself, and
>>> one in the transport (PCI or otherwise) that it is connected to.  By
>>> linking the two guards, we don't need to be careful to always use the
>>> right one (with the penalty for getting it wrong being to allow
>>> through a reentrant access with possible security-important
>>> consquences).
>>>
>>> A concrete example of a bug this fixes is that the virtio-balloon
>>> device uses aio_bh_new_guarded() to set up a BH handler, passing it
>>> the backend device's guard, which is ineffective at preventing
>>> reentrancy via the PCI BARs which check the transport's guard.
>> So we now have a bottom half accessing the same guard as the PCI BARs
>> guard... what happens if the bottom half takes the guard, then the vCPU
>> thread runs the guest and the guest tries to access the PCI BAR registers?
>> Will the guest see blocked PCI accesses in that case?
> 
> My assumption was that the BQL avoids this -- while the bottom
> half is running it should have the BQL and the vCPU access
> will be blocked waiting for its turn.

Sorry, I might have mixed up bottom halfs with iothreads ... so if BHs run 
with the BQL locked, it should be fine, indeed!

  Thomas


