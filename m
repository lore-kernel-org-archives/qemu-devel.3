Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192A6606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ewV/ODXV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rchXdOu5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYJn2-0006iV-B8; Tue, 01 Dec 2026 04:04:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYJn0-0006i4-Q6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:04:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYJmz-0005fw-0V
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:04:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796115881;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=W5YK8aUKA5JHKT10nfidK/zOPytHQTrsrlOAGmFHuJw=;
 b=ewV/ODXV45scxauxothEdEMJ2BtrvhfmcEUtr7VQXUcAZRqDUrvZ5aloVxZAFVfAuhYaDa
 k5rPjqk/YXicUWqdllgovbBBav37fbmTOJthYQ5O7UGrii68GCQ7gU2Ac84s8VLLTaEx7W
 gOtYhZbyZsIFoLp+sHIgPaJIlIMuVis=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-422-g-4Z8z1NNQSbatCfWfSYQA-1; Tue, 1 Dec 2026 09:04:37 +0000
X-MC-Unique: g-4Z8z1NNQSbatCfWfSYQA-1
X-Mimecast-MFC-AGG-ID: g-4Z8z1NNQSbatCfWfSYQA_1796115876
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-c5095dd1514so1028447666b.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 01:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796115876; x=1796720676; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=W5YK8aUKA5JHKT10nfidK/zOPytHQTrsrlOAGmFHuJw=;
 b=rchXdOu5jQUdoG/ufb9gDIFVjW4S171T0c1iwVkonsA4scgm9bukiy9TRM5ObgKo1B
 4vajjfxQlj7kFgBFJGv9nIISgGtHlqXPLEY1+A7HG3ypaF4BoqLSkPLhCXxzt1cJ0nz5
 87z9olTlxDFLznEFcbuQzOkb9i6Ic6ynkArqLyNEcRXAD3H23E9rcrhLGkNx5wAj0vKT
 GXoS5CCPmdMC7pw1p9woBJH4BmTvmI/FfWBxKZssqmRzd9XfTG9vZEicNZ/UxE8XAKMl
 rilfPzj67V1AEOqDc3XmKYAUxJ3J+KYoADWvJYDTd/nGyLSfryUWj6FcRUMWk1ZgVS5g
 8BYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796115876; x=1796720676;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W5YK8aUKA5JHKT10nfidK/zOPytHQTrsrlOAGmFHuJw=;
 b=DFw8u7Zr4hN1N+4niiN3AKu/oSvPe6KuN2C9KHUX7zHn0BjWLcSLaAtW00koVupX5q
 RGCaEvTfbpxEgGsR5kKo4jbbTRo9woK9TOlqpL75ZTLz4ge0nDIB0VGQsnIywqxhzKU1
 3M4/mSqfOPMl3Z/qfQh6GjflKGJRIvalXv1SXkOS27ITZOoW/oY1M86cZYcTPaZGAMvS
 V6uMYTVT3/ib8Qw9dTZ9I/aSRShnLhpL8Mt1CpV75mc6Woib8BSVH7osq1/JSev7wvVY
 WgJKaNgJ4WZRQvQnzc5n1C31lLcmQE0jaIuElnKD6GYMvYyu1niqoCecrV1/LIIcqAro
 x7uw==
X-Forwarded-Encrypted: i=1;
 AL+hErG0wkN2hbNkjsqsxVjJwqUadCgNUuu9qquDGFtdjwsqhzuQ0ctmo2fMNpIN5ij86pybkIG9oX3ml4DN@nongnu.org
X-Gm-Message-State: APuU4Z/HoJCpapRJhpQZy+2AmjKixpbNCm+Ek+TC0f9qpeBp1ngTRJ+5
 zxmV7HrRvjFE2XMW/JAHOpe/aY9gNqZKeuKI2+2v5++PhMjkQ0ibBPWIFP4ZYIxBOhA8M0CqJnj
 uWTKZ7dr2YLnWJo5W+YpAMNXvYxC2HFva/R3rlOkF7vHYWSELbFNBJAbv
X-Gm-Gg: AZFdTZclvMZvk0XoCS/xt+qGbEXoOVigPzlcOkYUJqOa8vb1iriqtg9VaKa7Zqtm5PG
 PeCfcClPgOr4ZBlq+e1B4nFglOmJHB6NTA40pN3RVK43tXiPPSZLRee6A/aG+HR9+e2fmx3WOwS
 Wh2TaNhDRJptJcH3ol5bB+MoRXQmybApi8DC/ex0us4VF9lWu66rnpCelhVa+3BIRby/vtQw9dT
 69dvtWgqTSjnMyfyRuf33RzfFfoQf91d+4CyIK5nhDeN0bk7lT4i90YOyiPTjz4HBbcz5AkICpp
 tmvf3rEaSUcqYGWpN0RvIh6MWUQdMF0HIzSq/WKCjcGZtJpCEijRkq1LvZKZ2uB2IwIwKbYMI9B
 58sZ7ulKwqS+mRIK9jGsKsHW66jUEaI/gwtJvX+U6cXk=
X-Received: by 2002:a17:906:4446:b0:c51:a127:efd0 with SMTP id
 a640c23a62f3a-c51a127f3abmr1252861666b.21.1796115876453; 
 Tue, 01 Dec 2026 01:04:36 -0800 (PST)
X-Received: by 2002:a17:906:4446:b0:c51:a127:efd0 with SMTP id
 a640c23a62f3a-c51a127f3abmr1252859366b.21.1796115876039; 
 Tue, 01 Dec 2026 01:04:36 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm76474513f8f.59.2026.12.01.01.04.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:04:35 -0800 (PST)
Message-ID: <083eb355-d3b5-4950-af5b-157fef57d4c6@redhat.com>
Date: Tue, 1 Dec 2026 10:04:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, =?UTF-8?Q?Daniel_P=2EBerrang=C3=A9?=
 <berrange@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 Niek Linnenbank <nieklinnenbank@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
 <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
 <87tsky45s4.fsf@draig.linaro.org>
 <69b696a1-4679-4d7c-ae72-cf3ec624f48e@oss.qualcomm.com>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <69b696a1-4679-4d7c-ae72-cf3ec624f48e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 30.11.26 um 18:30 schrieb Philippe Mathieu-Daudé:
> On 30/11/26 17:56, Alex BennÃ©e wrote:
>> Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:
>>
>>> On 11/30/2026 8:27 AM, Brian Cain wrote:
>>>> Link: https://lore.kernel.org/qemu-devel/20261123170050.4166517-4- 
>>>> berrange@redhat.com/
>>>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>>>> ---
>>>>   tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
>>>>   tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
>>>>   tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
>>>>   tests/functional/arm/test_replay.py     | 10 +++++++---
>>>>   4 files changed, 43 insertions(+), 23 deletions(-)
> 
> 
>>> I cached the asset at:
>>> https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
>>> d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb
>>>
>>> I'll let the tests folks see if they want to use it, or update to
>>> another location.
>>
>> We should either update the tests to use an available package or drop
>> the tests completely. It looks like Armbian is still going so it would
>> at least be worth trying their trixie images.
> 
> These cases are useful for my area of maintenance please do not
> drop them, it is still cached and working for maintainers and
> developers to run tests since some time. OK to mark it skipped
> on gitlab or if no cache available. It isn't because nobody is
> willing to serve the files on public places that tests has to be
> removed. This has be discussed over the last 5 years and there is
> no official decision taken by the community on how to handle that.

IMHO tests need to be reproducible by everybody, so if the asset is not 
available in the internet anymore, it does not make too much sense to keep 
the test around for private use. Otherwise we also won't know when a test 
has been completely bitrotted unless one of the few private users tell us.

So we should either update this test to use Pierrick's copy, or update to a 
newer version of the asset on armbian.com. Could anybody propose a patch, 
please?

  Thanks,
   Thomas


