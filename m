Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F35606A333
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AiAkBbmE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lFpJqTm8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ1Zb-0008Jg-2m; Thu, 03 Dec 2026 02:49:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZ1ZW-0008IU-Ta
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:49:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZ1ZV-0007z2-Bq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:49:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796284181;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=7xcyiy2g79QBBGh3nfXOZnDA1UawRy5HF6zmVLC1w2o=;
 b=AiAkBbmE15EeIdlMF8zqSkzV0Ml4YtnBksZzsYte6HtNZTJMuiIWzXJap5C6NbtIV4KpWl
 couybIg/OalKp7/RF+xnShfZN5syCMNHeJD0Q51cG5DwucU7xHondRhAJf9N1WEtmHiH0C
 g3sLOc8BWJt89PGPfwxuXchTMbhLT1o=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-120-MWAeofDMMKmHhriUC3fPcw-1; Thu, 3 Dec 2026 07:49:32 +0000
X-MC-Unique: MWAeofDMMKmHhriUC3fPcw-1
X-Mimecast-MFC-AGG-ID: MWAeofDMMKmHhriUC3fPcw_1796284171
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4ab855a8c21so11416178f8f.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 23:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796284171; x=1796888971; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7xcyiy2g79QBBGh3nfXOZnDA1UawRy5HF6zmVLC1w2o=;
 b=lFpJqTm8+9wWib3VPqWQHwFje31NJvJWnwFl9jF4Hgi/N0K2zxM1jKetWKVwmpqPMg
 rGjUcy7PFh9waGy3XeJi0jvP0hTj20os3U+i3gMG30DRutqVBqxeGSmHbAHNpQXnI5FT
 Ze2E0BaiTzEgwIQWqD+AZkcpRRqKJMHydze7oefQnDuRo3w/vrokIl+Bdm8ckQ6boB6Q
 nZzIQUb4AS3frLNyB7/VKLV3RPoO50EMLkwsyyzHuiLLXo7TPovhubGXDBZcRiE9gwMG
 KBbEOLhrDL/kVJhC/43HXykt7Ie2+K+b1rMsTa8eYujutaLOQfCaKkTZo74jwO1rvHIZ
 lL+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796284171; x=1796888971;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7xcyiy2g79QBBGh3nfXOZnDA1UawRy5HF6zmVLC1w2o=;
 b=EadTy0lw6aTqYU63+/CdwEMxuPDGc8g0xXDfyNOtM1ygxkE5Z6J2F22pNC0XdEPp0+
 pnXHNj7M1Sm4JC+EoVuWGUb07WyjnVluNANJt1YujzwITa98pllbiz7MnNYIF0QP+N0L
 xtpvHXWGl6VBJ7CbSAHyggZX1aidNeXQgW6yetQOeHpyoxNNiat2eRx20gmxUKGZtVHr
 2BFuxd9moQest+I2OIj7cL0KQy5foe5rFPVGfv2EzgOYtK/r+pMqdOZjzOIXIjAnZ428
 2uZ4GF/BsC1Da7eLZIpXNzr8dhfSq28cSI9NFEVaUloDtkcOBrHTrUOxStft6zoNuHcO
 sCow==
X-Forwarded-Encrypted: i=1;
 AL+hErEHZIJ2LQz90zwdHJsxe4h7EFEcUyGbrksAJVHDazkYC0gTO/C6MquSjq+BC5MBcNwB7ypSjwS+Zqg8@nongnu.org
X-Gm-Message-State: APuU4Z9tTT5P38rVc/awlN+XRTfSnM1IIzZSMz/G7GZGMl+NPGd02sUd
 sL4VY4RT857indoZwtpoBzxSgsUbCJpG38NMAt3BL4v5K97tkB0+5ninoAu1KvRkwB7+moXuZYG
 UMeGiY6EIk4gdGQ0zkfo0PSVoG9w+4akJSmFMk7CqMIh/UnF7KX/lklLh
X-Gm-Gg: AZFdTZfJZaumxhNoxnmetSBu+sxCj5hE1SBAXt60bzC+wVfRgsZMZaJlzOD2x+lxRbr
 8N5QystilTM2V5SMTNTGsLT8R5Fti486AB7/gURLQd6L4fdPuSIAwNK5Ha9GdkTtlpj+99IIHwC
 S4EY6VLyVIEj9Y2eMIE927S7fUaAYazACyX63QulgxfifWMUqjVTrdQq0joobM58TPVRw7FqmP4
 8v50CL+i86Djk1d0zTrM4e43xk6hNSjEE1YfKsP4kvElRaEs0FgoGFez68sKXb3uQ7gPVjgWjRp
 Y8je4a4UcizRcLqwWRCE2OY1Kvgib3xPHS0Oi0h53n8IJXbnZwIdzC7vROgPbUSBy3mXnSQdO5b
 TKeg7RsSmLeGLc1EdJwzHzLV3x/gt7dZZlDKdnSq4S5E5W4JcR4rwIwfM3sIVY3H7UxUX76rtiq
 sh8N6gIq5RGCH2
X-Received: by 2002:adf:e00f:0:10b0:491:d224:aa78 with SMTP id
 ffacd0b85a97d-4abb27275e7mr60526544f8f.26.1796284171178; 
 Wed, 02 Dec 2026 23:49:31 -0800 (PST)
X-Received: by 2002:adf:e00f:0:10b0:491:d224:aa78 with SMTP id
 ffacd0b85a97d-4abb27275e7mr60526523f8f.26.1796284170746; 
 Wed, 02 Dec 2026 23:49:30 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm69346218f8f.46.2026.12.02.23.49.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:49:30 -0800 (PST)
Message-ID: <9252d7c9-c802-4867-9b48-1c5e8fb36038@redhat.com>
Date: Thu, 3 Dec 2026 08:49:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261123081546.49210-4-nnmlinux@linux.ibm.com>
 <af9fde4f-47fc-4a17-8a01-09ca23877907@redhat.com>
 <e2fc5cdd-ecc2-409f-a9f4-2fa1786fe0f9@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <e2fc5cdd-ecc2-409f-a9f4-2fa1786fe0f9@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

>> assumes the reader already knows EEH, PEs and the pSeries VFIO>> error-recovery path, and the majority of qemu-devel does not. Please
>> rewrite it to start with a problem background that answers:
>>
>> - What is EEH ?
>> - How does it differ from PCIe AER ? be explicit about the differences.
>> - How does this relate to the ongoing proposals to report PCIe errors
>>    to userspace and drive recovery from it [1] ?
>> - Which platform, which processors ? PowerNV bare metal ? pSeries
>>    guests under PowerVM/KVM ?
>> - What is a PE ?
>> - How does recovery work on the host?
>> - How does it reach the guest ?
>> - What is RTAS ?
>>
>> And then state the problems, not just the symptoms.
>>
>> Please also fix the cover letter. It seems to still describe the v1
>> disable/restore design, and has no v3. changelog section is confusing.
>>
> Sure, will address these review comments in V4.


You should mention :

   https://lore.kernel.org/all/20261123102237.95860-6-nnmlinux@linux.ibm.com/
   https://lore.kernel.org/all/20260901174110.45356-1-nnmlinux@linux.ibm.com/

Please go through this design from Shameer :

   https://lore.kernel.org/all/20260929173305.204856-1-skolothumtho@nvidia.com/
   https://github.com/shamiali2008/qemu-master/commits/private-master-vfio-aer-test-v2/

and check that it does not fit your needs.

Keeping the BAR mappings alive but disabled after a reset, that should
have invalidated them, seems wrong.

Thanks,

C.



