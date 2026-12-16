Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7708606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FpSVCj7x;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=W1ZAiNHe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdl63-0003IZ-Gg; Wed, 16 Dec 2026 04:14:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl5z-0003FP-P4
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:14:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl5y-0001hD-4D
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:14:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797412483;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=9RVHIWhJ24Fvy6UNI4rX7sCoxsKhyTg2ZUskRNCteFM=;
 b=FpSVCj7x+ZVVJMi+qtg6QfO6IQZ0jLXpMyJWN00lECTG0mcxfdvg3HI22a1mVrIVSj78au
 bib969g5lW5n2jG9SEPkOGzP8TuyPasL6kFfa6EGC7voDrWHInPiDEdNUOPyVUvUQz85jA
 ePU7ht0EscndujpKrR02KBSiDCNKPOk=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-153-GN-P0rRKNb6il8sC0G3cyQ-1; Wed, 16 Dec 2026 09:14:41 +0000
X-MC-Unique: GN-P0rRKNb6il8sC0G3cyQ-1
X-Mimecast-MFC-AGG-ID: GN-P0rRKNb6il8sC0G3cyQ_1797412480
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c558d0d3417so161260566b.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797412480; x=1798017280; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9RVHIWhJ24Fvy6UNI4rX7sCoxsKhyTg2ZUskRNCteFM=;
 b=W1ZAiNHehkj1U5jP6NNgrF1OXY0wxqfR5cfsFN0hCR5uzgv0w/GiYH65BZLDcIDCzG
 7CC/v5+nDKFKE7pWHXwxtwmA3nrAktl/chpGiWR3jxANUFRL+486QYfAWpP1iVCYX1kY
 MPXgW2i6juTlR1YBOslV+fQ8F+Z316WVTY89w56z7thrVYOkX4hnBJQ/j9BgcTDq9Xgc
 ozAM92NnL9pP8OC9KNNYLXn5vGxXxafRpI1kryLY6t+nb1cB3+yk/ajP9Yjnk9PNx7ld
 t6OBPWavAfKzPMn3mVZ9UWrULA/MQEuqayP0P0XgEd9Zu84Im3hh0zDGowc99Q2VJxkF
 4yLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797412480; x=1798017280;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9RVHIWhJ24Fvy6UNI4rX7sCoxsKhyTg2ZUskRNCteFM=;
 b=vrUndK2fVLuFnucKnOsP6c/pTL8sRyXlifx8BVYWNTh+xJPcTXaB31ljRMduqfWSNb
 C2wkm6BLQ1o56CJFkgcAoEk63PLzr6Bw+qC/ZawqhI4Et4F1SNd/4LXG+kPvwrcl1pTK
 eMRIGehWOFX84/d+oszHTSnGrhuv2aDtBpU+T1M/1zfQlWTZvQ0VPjzFFdQYbu58cw7e
 s1hcjAJu7Bm00WkCssrNX3WAE7IeEyz/agQrzZd4T2hMCah1dREjUlgnmRnB88YuQuqo
 5qSGCnhkSr0NfHC0YEGC0sYRafSul4JmV5iDnTyQmxPDogw4yrcpQ4jqlZ0ZogX0D+Rp
 qHqg==
X-Forwarded-Encrypted: i=1;
 AL+hErHhr74WwW1eSAGdtduvzHpKlhwTEhJgLN/Rr5rOtD6KuA2oy2QUq92lm1OIzpciV7t+HW/WPcpXQV4D@nongnu.org
X-Gm-Message-State: AB4q+uF6tP4QZqMnWDs+NWXfYgkHE+oAqLzblDyqR5i4+r5aqNuIRXwY
 4upm4WGI5ZA7p+Dg4t2kP5L209pCq03DdN44sMJwjHs6K1WoPkrGxLcapWaVgjF/0cmgrX2eKj4
 6Hy8gXD8XkfK/YQGobD7hGT7V3l+tiZxsXf+sJ8U0qXX0+pixTD2V2HRa
X-Gm-Gg: AZFdTZc7zUXcUTO/Dudxb39/JTQVcbCx/eoxZzPO5Ro4pe9SogH7CrHPMmjWO9f4gu+
 5h7Bm6uf+yL/dqYvji0nLLsrYQTVKkIxXpgzxa9wpw/lbdp54nidhcddbynxYu/HMm5yK5vggkN
 TsqKrQv36ZWat10e1Z+UQHUf7GmoiCS8EPc4ziYMEFPhEeEc4w2jf3Pm3SuRQ7DWGGFNwY9fh/b
 x9mhey86vjYCmPs16dXxY4gFHfSPZtyG4CCBwZTcp9DhQzMOXup4QNmGafcthgS3b0TbsEy+ygr
 BTj8uJ1QvPoMbMkX4tFSiLOID80Ga9WoMyAdUnelAm61+ki9ZZtp1kBwTRiRm1zuLox6oY1KnQW
 RI5kmwkZE5Ijr6s6NFOEjp0Oz+1/ZrPvYmGQt5k0ePKkR0IiAhO16o0ugwi6cqQaxohgE//kJzu
 fvWwVK9+9r7/pzkWlFfeqRL8Bl
X-Received: by 2002:a17:907:3d0d:b0:c56:b19:4374 with SMTP id
 a640c23a62f3a-c567502a213mr107585366b.23.1797412480271; 
 Wed, 16 Dec 2026 01:14:40 -0800 (PST)
X-Received: by 2002:a17:907:3d0d:b0:c56:b19:4374 with SMTP id
 a640c23a62f3a-c567502a213mr107582066b.23.1797412479886; 
 Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d?
 ([2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7a7sm4420403f8f.17.2026.12.16.01.14.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Message-ID: <a69d1e77-0982-41a3-bf78-10bcf57ed21f@redhat.com>
Date: Wed, 16 Dec 2026 10:14:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio/migration: Use qemu_put_buffer_async to avoid an
 extra copy
To: Jie Song <mail@jiesong.me>, qemu-devel@nongnu.org
Cc: alex@shazbot.org, peterx@redhat.com, farosas@suse.de, avihaih@nvidia.com, 
 Jie Song <songjie_yewu@cmss.chinamobile.com>
References: <20261120162026.31245-1-mail@jiesong.me>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261120162026.31245-1-mail@jiesong.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 17:20, Jie Song wrote:
> From: Jie Song <songjie_yewu@cmss.chinamobile.com>
> 
> Replace qemu_put_buffer with qemu_put_buffer_async + qemu_fflush in
> vfio_save_block to avoid an unnecessary memcpy of device state data
> through QEMUFile's 32 KiB internal buffer.
> 
> With qemu_put_buffer_async, the data_buffer pointer is added directly
> to the iov array. Since the next read overwrites the same buffer,
> flush immediately so that the channel has consumed the data before
> the buffer is reused.
> 
> Signed-off-by: Jie Song <songjie_yewu@cmss.chinamobile.com>
> ---
>   hw/vfio/migration.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/vfio/migration.c b/hw/vfio/migration.c
> index 69d50cebdd..e363250b79 100644
> --- a/hw/vfio/migration.c
> +++ b/hw/vfio/migration.c
> @@ -476,7 +476,8 @@ static ssize_t vfio_save_block(QEMUFile *f, VFIOMigration *migration)
>   
>       qemu_put_be64(f, VFIO_MIG_FLAG_DEV_DATA_STATE);
>       qemu_put_be64(f, data_size);
> -    qemu_put_buffer(f, migration->data_buffer, data_size);
> +    qemu_put_buffer_async(f, migration->data_buffer, data_size, false);
> +    qemu_fflush(f);
>       vfio_migration_add_bytes_transferred(data_size);
>   
>       trace_vfio_save_block(migration->vbasedev->name, data_size);

Applied to vfio-next.

Thanks,

C.


