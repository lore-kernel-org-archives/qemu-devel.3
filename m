Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3573606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eUCvwDNA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YyGgpVnH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xag7g-0004PJ-L1; Mon, 07 Dec 2026 16:19:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xag7e-0004Or-IB
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:19:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xag7d-00062F-42
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:19:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796678384;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=cFs8BMsqYeEcpbOKEwNMDc+9Ei9d0OzgeDqqNRVcnFQ=;
 b=eUCvwDNAu0kFulbBTvBj2LbYX6nXChcA7kA7dqvSRRT0J5fvv4fnH9Wr6mZizQWIk70v2l
 CLAgqRBVZfJDtnqR/RazwinEMNKlfmamQFRqXnWOpbsvc4pWLgBdyGfybF4u118Lf3HG70
 k7YMuK9DoExbqNwzKWRiukGoZy/tPuU=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-0fqxwpzYM0yOIVNRhw4I7w-1; Mon, 7 Dec 2026 21:19:42 +0000
X-MC-Unique: 0fqxwpzYM0yOIVNRhw4I7w-1
X-Mimecast-MFC-AGG-ID: 0fqxwpzYM0yOIVNRhw4I7w_1796678382
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-949dc497896so413132585a.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796678382; x=1797283182; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cFs8BMsqYeEcpbOKEwNMDc+9Ei9d0OzgeDqqNRVcnFQ=;
 b=YyGgpVnHtSYjB5/kHdxFmqSD8GWxVvNynTiDoA1uXPpZZxp+Xrsp7hLGsPp+wgLRSy
 OduoUbYELCT1y09kDgFKenUX56c40vjDdlnRGMMovp4gMFfP1CEiV+8WmRr9BQyWIo3Z
 1ulbsrkxpoXKm7KcI9sSFmrLcwP4/l5prdxoPpGLiPwsbNg0smMnLE65bUp5LyYuP/oF
 SZr46LaSAWV9IuX5hLvYmfKAYmG5R1orVgJMS6DR/zAHs7ClhZHcCVexWR44d30p6Ai9
 JBuiHdkbwOqOcceiSImbphbhroo2bW2bDxLAbd2KHpzpk8HB9nwWhU/dwWk5kW3CnnnM
 329w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796678382; x=1797283182;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cFs8BMsqYeEcpbOKEwNMDc+9Ei9d0OzgeDqqNRVcnFQ=;
 b=FIORYG/ElMsTfYSoGeEpYz9HKSvlCgd+jCnPkxuzPqwYtBOetDsXBKtvJM66sPNmc+
 pd8RBZXtlLAf6A9lbYnWE8D3CtGq/WNxxwFh5WsbdG2k2HDmDoF5w90svu+kW+jHbapU
 /gKBEyCbKorgE4bRUNc2Z8JSo/So2vTmL5dGI4QYZWzZYhM1SM7RTNbtyKEsacjLr9o8
 Utiq1ASF78qvTw7KxwYJr1gHgZwe/RgMB+rUR79JIwp66zfRlTbaN4aXXmJq3520LfGV
 +tw3KO4HZjWniHDJ+DRxX3cchB1CcHiLxAaRuHw9Uz+nqYL0idbRRuYXQVYZhKHCOm3t
 9Wlg==
X-Forwarded-Encrypted: i=1;
 AL+hErFtMUjsHNx+RoibDQ6+FMpVK0pngdCgTUHuVsG3zwnQK6+o3kvcEyio9kHvEtOU4yP8xquXgEJ22Wd8@nongnu.org
X-Gm-Message-State: APuU4Z9tESXgYSKisujqKYRrTaRWpL1IPHacKHAZoqYPE/7TNncU/NAb
 tE0SJV++KxEJN8hAzP4kzw+WWPPWDmzKZF5+XEoPiXkMUxIwPbAuDZ/ObqyYtd30/05JrRpGq6Y
 Wa1x0DnYQH4zESNG7aT8s4xZi70iaiDwXz2m/+HyUlQiumJpAG79zEtez
X-Gm-Gg: AZFdTZfAa3qf9gdUHVTFS2kFFUbnaWEstW+s6RZDwGH/NELbVXmy5JjbyLYfTW0RElz
 B77+29oi1Nk+tfsWQTVRa6InFLaDfx5uDYe5ZtybVfLXlz6H2ujU/sQnycKA5qU1qGUVEeexs26
 yxVAYh1wmQ0SdDlSguxy+vv8M8tGBO3gbhYb0BENNCHRPpPLS8mXXnjg1KqRQnAqPQIiQfKobNr
 rfWeb2lD+LMyypln4SNNKA8BH0fM/Dyj5dC9ZA9LXguZe89UsD87OCQ/OIKPMx4+2xxtZIa/IlJ
 tIVajpde9JjRWu578qx/CpXYNY3SHayI+L6OvyqpWLIXS7Wx+3gWq6wF5YccZnIFKHXFjQTgpuG
 lWM/DVkZUmnBnTBdcti/qrw3DLXtmtAh4X2l+DdE0LMI=
X-Received: by 2002:a05:620a:3956:b0:949:6cc5:7641 with SMTP id
 af79cd13be357-94a82792760mr1664244185a.22.1796678381652; 
 Mon, 07 Dec 2026 13:19:41 -0800 (PST)
X-Received: by 2002:a05:620a:3956:b0:949:6cc5:7641 with SMTP id
 af79cd13be357-94a82792760mr1664239985a.22.1796678381073; 
 Mon, 07 Dec 2026 13:19:41 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05b6264sm98889186d6.43.2026.12.07.13.19.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 13:19:40 -0800 (PST)
Date: Mon, 7 Dec 2026 16:19:39 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 03/13] runstate: Add an intermediate VM change state
 handlers SYNC priority
Message-ID: <axci67xGzujs7Pjx@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <2f8d2c6eccb373a2a6d19245386889b2ebaf5cba.1792758435.git.maciej.szmigiero@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2f8d2c6eccb373a2a6d19245386889b2ebaf5cba.1792758435.git.maciej.szmigiero@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 09:16:14PM +0200, Maciej S. Szmigiero wrote:
> From: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
> 
> VFIO code needs to register a VM change state handler between NORMAL and
> HIGH priorities as a synchronization point/barrier between the first state
> transition of its devices and their second state transition.
> 
> Add an intermediate SYNC priority of VM change state handlers for that.

Maybe HIGH/MEDIUM/LOW is still better?  SYNC is leaking one use case of
upper layer into a generic API, IMHO; the MEDIUM can be used to serialize
things but can also be used for other things.

> 
> Signed-off-by: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>
> ---
>  include/system/runstate.h | 2 +-
>  system/runstate.c         | 3 +++
>  2 files changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/include/system/runstate.h b/include/system/runstate.h
> index e28261ec4a20..c10d9dc8b751 100644
> --- a/include/system/runstate.h
> +++ b/include/system/runstate.h
> @@ -16,6 +16,7 @@ typedef int VMChangeStateHandlerWithRet(void *opaque, bool running, RunState sta
>  
>  typedef enum VMChangeStateHandlerPri {
>      VM_CHANGE_STATE_PRI_HIGH,
> +    VM_CHANGE_STATE_PRI_SYNC,
>      VM_CHANGE_STATE_PRI_NORMAL,
>      VM_CHANGE_STATE_PRI_MAX,
>  } VMChangeStateHandlerPri;
> @@ -163,4 +164,3 @@ void qemu_system_guest_pvshutdown(void);
>  bool qemu_system_dump_in_progress(void);
>  
>  #endif
> -
> diff --git a/system/runstate.c b/system/runstate.c
> index 5f16f09507ed..6039bb81ecfd 100644
> --- a/system/runstate.c
> +++ b/system/runstate.c
> @@ -313,6 +313,9 @@ static VMChangeStateHead vm_change_state_head[VM_CHANGE_STATE_PRI_MAX] = {
>      [VM_CHANGE_STATE_PRI_HIGH] =
>          QTAILQ_HEAD_INITIALIZER(
>              vm_change_state_head[VM_CHANGE_STATE_PRI_HIGH]),
> +    [VM_CHANGE_STATE_PRI_SYNC] =
> +        QTAILQ_HEAD_INITIALIZER(
> +            vm_change_state_head[VM_CHANGE_STATE_PRI_SYNC]),
>      [VM_CHANGE_STATE_PRI_NORMAL] =
>          QTAILQ_HEAD_INITIALIZER(
>              vm_change_state_head[VM_CHANGE_STATE_PRI_NORMAL]),
> 

-- 
Peter Xu

