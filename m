Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8343C606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iXi4haAt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pp92Orxk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd0QF-0003fx-Jl; Mon, 14 Dec 2026 02:24:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0QE-0003fa-56
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:24:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xd0QC-000280-PP
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 02:24:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797233072;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=EB7McMxzhd5NZxJ6P0jxP6nlu+dMddAbpK0XOz5yuqQ=;
 b=iXi4haAt0YUvyixO2979+4QACWyP2OLM4qQrDgg5wpWkXK+NHFLGpgmnwuaelCud1EJ0h+
 Dx9zg175LmmGIIeg3LEhpujpCBJYzU2fK3rdi28QL5p8Yg0xWstSJAvqPwQUlp/v/VuEA0
 gkUSJtqOwvfTB4nznsmEj2D9ENnUtzI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-246-_d_xF3VlNQyrpqeQbrJLwA-1; Mon, 14 Dec 2026 07:24:29 +0000
X-MC-Unique: _d_xF3VlNQyrpqeQbrJLwA-1
X-Mimecast-MFC-AGG-ID: _d_xF3VlNQyrpqeQbrJLwA_1797233068
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48e0fc747a7so2097653f8f.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 23:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797233068; x=1797837868; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EB7McMxzhd5NZxJ6P0jxP6nlu+dMddAbpK0XOz5yuqQ=;
 b=pp92OrxkufgxWhVUJNJufZkDkArqvMZqP/Ea936/k1aiTxo6amxHggBbfNU9o1p+4l
 Jo1pT3Mq2XGRIHdrpiqs9IsiY14uUXW8chgh9V9xKiaEkLK7G7pysMyQIgFauGUg+urv
 anXdQYgBDxfCfdeQt1zy+wSFP0bu/0ZuU9THN4WKjrUXAtRzyxRWw8d4ho7qkipTxC7S
 +9PlrZShrKSjM1lE29M4Hh6Boh71lI1naunYgbihBfy5sJqlKRnuBZ/kF2wgmwL84xi9
 UJ5UTW/2XMcHfcplDjRKmxz3qoxDeNNbmpNEIcnnCBBXHSpy0kYOcZlpwBG9P9IK+qRv
 aziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797233068; x=1797837868;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EB7McMxzhd5NZxJ6P0jxP6nlu+dMddAbpK0XOz5yuqQ=;
 b=ZM/70lvBplhPfIocr1zX3T89swHrjOeo1u2Y5PXZpPi+IPKy9Kxaq7ivWgM9tJ2Ry4
 jZBsHTMazsJqat1eK1E84Wg/tgJWMP2KVqmDQdSXKYB1EL/EJOhZOXyCPUfAKdtF+Czo
 e5sG9Cj0ps9PGgGRcx/KfqmJpR/tmONb9AKkzUXyu3lgY4jU6Oh40qdpk9TeYa2D36LX
 xa3TxeHqHlC5K+/U9B38tYBe5a5y6rhmxp6gVgAxC87MyNQ9VYAa7SqJlNJf0p4r/yRM
 W8kn8stOJ2fPA8a7Q7MJfP4uevMV2I7Zo5uo3pdJwvfQ8NxiNbcrg3/nr1pcu0c1cxmw
 6uwA==
X-Gm-Message-State: APuU4Z+1/mrHcQmSuXq+Xdrxl2SHVHESGAiyZRR2ztktjkgAyEaITHr+
 Trlum0KbiDkPtDNWTtM7vzi+EcZbsZWrOW00kBzLWfvVAQfLdkyQJv8/4mpavBE9OSLvysExavW
 izlOZpuHq9L0lH+nlwhd8yFMJltyOPu23TqR9xSFytA5bJY6O4RmJPXrnQk0pAJuV
X-Gm-Gg: AZFdTZfuhZHAAtWN/VK16ATYHIKJF+I1PZq03CQDlLcx+yzoCqgGlZae9t7R1OcKdl4
 vLH2pCzkI3ACn2OFLus21nExsWR/5hER8TfH1HEV9oRakSZUpOl4mXWSgNtYn7ugIR8HFpARPeF
 r2zZoX5mVosvaQ91A55rYNGnj04ZPa1bjvnmyoRzfHyvXEbRUuVzfTJL1/6qkn2fQ61mTKaYArM
 LM9dIylDPdJ4+47fO5PiCQ1Q+5bCQxqB4bcT2RrLZabxsSMW3EIxIRafuipOm+nRYxvsMhtMbzb
 U8DSFVNBjf/Wy4krDXt0Dw9CDB+OOutjlXxcAeAEGkXBi2Z/DjZT6q0shmbo7urnN3aaQlEXack
 lCf8heWQkTdqaJh8o9neifThI4LI4b5z5tliGPkN6zIJMTBV2KNANNyTqm8m/CigVu66JwcUAln
 7eoQ2CplKwiSgp1Q==
X-Received: by 2002:a05:600c:8717:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bc368a2601mr83076595e9.17.1797233068187; 
 Sun, 13 Dec 2026 23:24:28 -0800 (PST)
X-Received: by 2002:a05:600c:8717:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bc368a2601mr83076415e9.17.1797233067713; 
 Sun, 13 Dec 2026 23:24:27 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d97cfsm8287280f8f.27.2026.12.13.23.24.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 23:24:27 -0800 (PST)
Message-ID: <f3935ea5-8558-4fdb-a5db-65dd4c1ca74f@redhat.com>
Date: Mon, 14 Dec 2026 08:24:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 3/9] vfio/pci: Rename IRQ functions
To: Alex Williamson <alex@shazbot.org>
Cc: qemu-devel@nongnu.org
References: <20261109090625.908592-1-clg@redhat.com>
 <20261109090625.908592-4-clg@redhat.com>
 <20261130154725.4e0a2f7a@shazbot.org>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261130154725.4e0a2f7a@shazbot.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 23:47, Alex Williamson wrote:
> On Mon,  9 Nov 2026 10:06:19 +0100
> Cédric Le Goater <clg@redhat.com> wrote:
> 
>> Normalize IRQ function names to a consistent vfio_pci_*_verb pattern:
>>
>>    vfio_pci_interrupt_setup     -> vfio_pci_irq_setup
>>    vfio_disable_interrupts      -> vfio_pci_irq_disable
>>    vfio_intx_enable             -> vfio_pci_intx_enable
>>    vfio_intx_disable            -> vfio_pci_intx_disable
>>    vfio_pci_vector_init         -> vfio_pci_msi_vector_use
>>    vfio_msi_setup               -> vfio_pci_msi_setup
>>    vfio_msi_enable              -> vfio_pci_msi_enable
>>    vfio_msi_disable             -> vfio_pci_msi_disable
>>    vfio_update_msi              -> vfio_pci_msi_update
>>    vfio_pci_teardown_msi        -> vfio_pci_msi_teardown
> 
> I think this one was named differently because it does both MSI and
> MSI-X teardown.  It's not an exact opposite of vfio_pci_msi_setup as
> might be inferred from the new name.  Thanks,

Will drop.

Thanks,

C.

