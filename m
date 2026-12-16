Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B725D606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I/v7cmYX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d/GYJkN+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdl6q-0004FG-G6; Wed, 16 Dec 2026 04:15:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl6n-0004Av-LV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:15:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl6k-0007HG-Dp
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:15:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797412533;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=jchd0De/QjA3uiHXdzKjMr5bYzhLXiWWpmo3FQ4IY2M=;
 b=I/v7cmYXsta6KAbpl4jLEiqgHswmSzBMDx45Rp5AfptQX8uYKIRJ2LSugn8dzWOsf0f295
 hx1EVeCmj4ZaQf3WlA0oMiWjlPQA0WvjPA7dWw1D+1Z2BJthtY7SLuZAim/jSh72cs3yTs
 O7088DKzwcLdhyURQIBRtlXpv6De7LM=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-0YzC8fIzOsyaDrcVeCysXQ-1; Wed, 16 Dec 2026 09:15:31 +0000
X-MC-Unique: 0YzC8fIzOsyaDrcVeCysXQ-1
X-Mimecast-MFC-AGG-ID: 0YzC8fIzOsyaDrcVeCysXQ_1797412530
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4cdb04d7ecaso1471579f8f.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797412530; x=1798017330; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jchd0De/QjA3uiHXdzKjMr5bYzhLXiWWpmo3FQ4IY2M=;
 b=d/GYJkN+tQqJ1yhlKw9qiMYfprM0WGOGabMmmB5gMFa0+KYjPAylf2bpzULk43J6Jp
 PxydNyFwmf2Mfd0toF9+zRdhGvs1rzhE7riPUo1vZCftl/7gE5BFuM3mIxDLznaznKN1
 poJp8wkTzL4/uaS8h2adzqbURh2FxUSWSQk7pt55XnD/hC+tgV1Ez3Qu4k+ytSjBeiXa
 e7GPMfhvvb+Fp8vxaTER/HaBAfD8dR5hPakx7a4R1BTaX7bGqPxxQA4235HeX8nmDpus
 yianMQ8h6ro3DTdJ7WPI4NEgjkjbiIjcdHcepX4wWUKtXyJjk6+I71fIAjW7Zd0Vp1Ey
 0GTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797412530; x=1798017330;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jchd0De/QjA3uiHXdzKjMr5bYzhLXiWWpmo3FQ4IY2M=;
 b=nFDPTa4kqItnjYTuk62EZbnzip4Sq+2LuIWw5leUHXgpZBxDRPZEhGoY50FvgdopfZ
 ccqq0BvGDn+Qv8v+A6HOFx4AkkIvneK3sVtGaZYIGCyjdTLuCzkReUBPyj8GVGQ2myr/
 4wipB/8myo/oTOGLO6syOYzxAV262EhajNGUYeej3qs9oIlXUR5WnKopFMDG+xWlza3o
 LZy7ZNcM5cDHchNT/HX7BP2AkxtTLxiyw1i/cJgLMHQuE71lhRqEEJcpbScg2HYMdeTe
 HrdmJD3MZFKqXa54Ri1pFazzxDJn2uzvMKq8aPp1VOe+M7sQY1MjZVN23Sm9/2UYaVxx
 OiMw==
X-Forwarded-Encrypted: i=1;
 AL+hErHERpVzZSPHC4gjTRBWa98OEXxM/wZGUza4nZ+ipjBxYZwJz2WgcfZ64xV+zmOMYuNHaXfe4kUkiyB9@nongnu.org
X-Gm-Message-State: AB4q+uHxe0Sb/i6NwttfEykkV4HrelvL4pzZXcAsB/eRG0AAVauQ1WDn
 j9pCzVqiJC2XlH7sHJadF0fMQt4NIZmkBBVhH/Vl4Wdb4TgxgiG8NR49884ozD040DynqERQ5VT
 Y9qGFwzjduVm89Xz1W1vxyNTnB/QXWFso9j8DgENzvvVnu9B576wOeWBdHR5CtvTG
X-Gm-Gg: AZFdTZev83VXS6mXRQihcsvMQ6iRRtrw4J757A5EwYQJadAM6qnvqIxHjk1BxAGqFtO
 vGu39AEglhT3lM/iT3NcjGfs7C+zEWjscSCenbbU0PhyJiLkmO5+BTTkuvUusb8lNOVzTFmzXD0
 yikJbpHjHmZpQ1FZeqkCOkyDASs4o5/WswBwD0PNZiNtX3mV5PcVO2QddjTqQ9nKzyp+Zg/amW2
 zeHdY13OLMz/ksYQjn7t8qGCcWAQwps1qi68+IgeOJLibk6Rpct0BT79nPYPAi8RBXLde6v8Ffw
 OMxoQcfbv8ostX6r18Zabtp3vQ/CCfNrW/vaj2FYQ8MBKBKsFDQ2/4gfw5URt7h4FZblmutM8QC
 XraP7RgHeNdIz+feTPOqKKjRneK50KQBnEk6mxExrR4qngVclAQJQt3qsk6mE1VkQn8lXIStHJ9
 3cdQ1qVuEPsZswBe4q1O5WNMkB
X-Received: by 2002:a05:600c:470d:b0:4bc:1bc5:6d72 with SMTP id
 5b1f17b1804b1-4bd936b5499mr30252675e9.11.1797412528702; 
 Wed, 16 Dec 2026 01:15:28 -0800 (PST)
X-Received: by 2002:a05:600c:470d:b0:4bc:1bc5:6d72 with SMTP id
 5b1f17b1804b1-4bd936b5499mr30251005e9.11.1797412526388; 
 Wed, 16 Dec 2026 01:15:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d?
 ([2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28b2dfe1sm295647675e9.4.2026.12.16.01.15.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:15:25 -0800 (PST)
Message-ID: <7183b9c4-86b6-42c4-8057-c8121b993570@redhat.com>
Date: Wed, 16 Dec 2026 10:15:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] vfio-user.rst: clarify handling of VFIO_USER_VERSION
 capabilities
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, john.levon@nutanix.com,
 thanos.makatos@nutanix.com, qemu-devel@nongnu.org
References: <20261214175525.80858-1-mark.caveayland@nutanix.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261214175525.80858-1-mark.caveayland@nutanix.com>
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

On 12/14/26 18:54, Mark Cave-Ayland wrote:
> The vfio-user protocol specification currently lists each individual capability
> as being optional and provides an indication of the default value within the
> description text.
> 
> Clarify that all VFIO_USER_VERSION capabilities are optional (including if no
> capabilities are provided in "version data") and move the default values to
> their own separate column within the capabilities table to make them more
> visible.
> 
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> ---
>   docs/interop/vfio-user.rst | 72 ++++++++++++++++++++++----------------
>   1 file changed, 41 insertions(+), 31 deletions(-)
> 
> v2:
> - Fix issues reported by Phil, improve the table format by adding links to the
>    relevant parts of the specification.
> 
> 
> diff --git a/docs/interop/vfio-user.rst b/docs/interop/vfio-user.rst
> index bdd73f41f4..248daa1d0d 100644
> --- a/docs/interop/vfio-user.rst
> +++ b/docs/interop/vfio-user.rst
> @@ -515,37 +515,41 @@ format:
>   
>   Capabilities:
>   
> -+--------------------+---------+-----------------------------------------------+
> -| Name               | Type    | Description                                   |
> -+====================+=========+===============================================+
> -| max_msg_fds        | number  | Maximum number of file descriptors that can   |
> -|                    |         | be received by the sender in one message.     |
> -|                    |         | Optional. If not specified then the receiver  |
> -|                    |         | must assume a value of ``1``.                 |
> -+--------------------+---------+-----------------------------------------------+
> -| max_data_xfer_size | number  | Maximum ``count`` for data transfer messages; |
> -|                    |         | see `Read and Write Operations`_. Optional,   |
> -|                    |         | with a default value of 1048576 bytes.        |
> -+--------------------+---------+-----------------------------------------------+
> -| max_dma_maps       | number  | Maximum number DMA map windows that can be    |
> -|                    |         | valid simultaneously.  Optional, with a       |
> -|                    |         | value of 65535 (64k-1).                       |
> -+--------------------+---------+-----------------------------------------------+
> -| pgsizes            | number  | Page sizes supported in DMA map operations    |
> -|                    |         | or'ed together. Optional, with a default      |
> -|                    |         | value of supporting only 4k pages.            |
> -+--------------------+---------+-----------------------------------------------+
> -| twin_socket        | object  | Parameters for twin-socket mode, which        |
> -|                    |         | handles server-to-client commands and their   |
> -|                    |         | replies on a separate socket. Optional.       |
> -+--------------------+---------+-----------------------------------------------+
> -| write_multiple     | boolean | ``VFIO_USER_REGION_WRITE_MULTI`` messages     |
> -|                    |         | are supported if the value is ``true``.       |
> -+--------------------+---------+-----------------------------------------------+
> -| sparse_mmap_fds    | boolean | ``VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS``      |
> -|                    |         | capability is supported if the value is       |
> -|                    |         | ``true``.                                     |
> -+--------------------+---------+-----------------------------------------------+
> +All capabilities are optional. If a capability is not included in the request
> +sent by the client, the server should assume the default values specified in
> +the table below:
> +
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +| Name               | Type    | Default (if unspecified)    | Description                                                           |
> ++====================+=========+=============================+=======================================================================+
> +| max_msg_fds        | number  | ``1``                       | Maximum number of file descriptors that can                           |
> +|                    |         |                             | be received by the sender in one message.                             |
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +| max_data_xfer_size | number  | ``1048576``                 | Maximum ``count`` in bytes for data transfer                          |
> +|                    |         |                             | messages; see `Read and Write Operations`_.                           |
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +| max_dma_maps       | number  | ``65535`` (64 KiB - 1)      | Maximum number of :ref:`DMA map <VFIO_USER_DMA_MAP>` windows that can |
> +|                    |         |                             | be valid simultaneously.                                              |
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +| pgsizes            | number  | ``4096`` (4 KiB pages only) | Page sizes supported in :ref:`DMA map <VFIO_USER_DMA_MAP>` operations |
> +|                    |         |                             | or'ed together.                                                       |
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +| twin_socket        | object  | (empty)                     | Parameters for :ref:`twin-socket mode <twin_socket_mode>`, which      |
> +|                    |         |                             | handles server-to-client commands and their replies on a separate     |
> +|                    |         |                             | socket.                                                               |
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +| write_multiple     | boolean | ``false``                   | |lit_VFIO_USER_REGION_WRITE_MULTI|_ commands are supported if the     |
> +|                    |         |                             | value is ``true``.                                                    |
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +| sparse_mmap_fds    | boolean | ``false``                   | |lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS|_ capability is supported   |
> +|                    |         |                             | if the value is ``true``.                                             |
> ++--------------------+---------+-----------------------------+-----------------------------------------------------------------------+
> +
> +.. |lit_VFIO_USER_REGION_WRITE_MULTI| replace:: ``VFIO_USER_REGION_WRITE_MULTI``
> +.. _lit_VFIO_USER_REGION_WRITE_MULTI: VFIO_USER_REGION_WRITE_MULTI_
> +
> +.. |lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS| replace:: ``VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS``
> +.. _lit_VFIO_REGION_INFO_CAP_SPARSE_MMAP_FDS: `VFIO sparse mmap fds cap header`_
>   
>   The ``twin_socket`` capability object holds these name/value pairs:
>   
> @@ -568,6 +572,8 @@ Reply
>   The same message format is used in the server's reply with the semantics
>   described above.
>   
> +.. _twin_socket_mode:
> +
>   If and only if the client has indicated support for twin-socket mode by setting
>   ``twin_socket.supported`` to true in its capabilities, the server may optionally
>   set up a separate command channel for server-to-client commands and their
> @@ -600,6 +606,8 @@ The twin-socket feature is optional, so some servers may not support it.
>   However, for server implementations that do send server-to-client commands it is
>   strongly recommended to implement twin-socket support.
>   
> +.. _VFIO_USER_DMA_MAP:
> +
>   ``VFIO_USER_DMA_MAP``
>   ---------------------
>   
> @@ -1579,6 +1587,8 @@ is a client-side choice; servers should be prepared to handle both cases.
>   This command message is sent from the client to the server to reset the device.
>   Neither the request or reply have a payload.
>   
> +.. _VFIO_USER_REGION_WRITE_MULTI:
> +
>   ``VFIO_USER_REGION_WRITE_MULTI``
>   --------------------------------
>   

Applied to vfio-next.

Thanks,

C.


