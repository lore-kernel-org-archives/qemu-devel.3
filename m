Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A7D606A339
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:23:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbCxF-0001HH-42; Wed, 09 Dec 2026 03:23:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhuwei@sangfor.com.cn>)
 id 1xbCwq-0001Eu-LE; Wed, 09 Dec 2026 03:22:52 -0500
Received: from mail-m10174.netease.com ([154.81.10.174])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhuwei@sangfor.com.cn>)
 id 1xbCwj-00034o-HJ; Wed, 09 Dec 2026 03:22:46 -0500
Received: from [172.16.212.10] (unknown [43.247.70.81])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7048078ba;
 Wed, 9 Dec 2026 16:18:27 +0800 (GMT+08:00)
Message-ID: <816e7f79-43f8-4e36-976a-229eb0e1eea2@sangfor.com.cn>
Date: Wed, 9 Dec 2026 16:18:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/1] block/monitor: fix BlockJobInfoList leak in
 hmp_info_block_jobs()
To: Zhu Wei <zachwade.k@gmail.com>, qemu-devel@nongnu.org,
 qemu-block@nongnu.org, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>
Cc: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Markus Armbruster <armbru@pond.sub.org>, niming <niming@sangfor.com.cn>
References: <20261128083238.1434965-1-zhuwei@sangfor.com.cn>
 <20261128083238.1434965-2-zhuwei@sangfor.com.cn>
From: zhuwei <zhuwei@sangfor.com.cn>
In-Reply-To: <20261128083238.1434965-2-zhuwei@sangfor.com.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa259e1e92d03a9kunm5d5434d3c9685
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS01IVhlJGk5MTBofHU1LS1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlPSFVJT0xVTEtVQ0pZV1kWGg8SFR0UWUFZT0tIVUpLSU
 9PT0hVSktLVUpCS0tZBg++
Received-SPF: pass client-ip=154.81.10.174; envelope-from=zhuwei@sangfor.com.cn;
 helo=mail-m10174.netease.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/11/28 16:32, Zhu Wei wrote:
> From: zhuwei <zhuwei@sangfor.com.cn>
> 
> hmp_info_block_jobs() uses 'list' both as the head of the BlockJobInfoList
> returned by qmp_query_block_jobs() and as the iterator of the while loop.
> Once the loop finishes, 'list' is NULL, so the call to
> qapi_free_BlockJobInfoList(list) at the end of the function frees nothing
> and the whole list returned by qmp_query_block_jobs() is leaked.
> 
> Keep the head of the list in a separate variable and iterate over a copy,
> the same way hmp_info_blockstats() does, so the entire list is released as
> intended.
> 
> Fixes: 93bb1315250d ("hmp: fix memory leak at hmp_info_block_jobs()")
> Signed-off-by: niming <niming@sangfor.com.cn>
> Signed-off-by: zhuwei <zhuwei@sangfor.com.cn>
> Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> Reviewed-by: Markus Armbruster <armbru@redhat.com>
> ---
>   block/monitor/block-hmp-cmds.c | 25 ++++++++++++-------------
>   1 file changed, 12 insertions(+), 13 deletions(-)
> 
> diff --git a/block/monitor/block-hmp-cmds.c b/block/monitor/block-hmp-cmds.c
> index 7bae4d425c..9a3df965b0 100644
> --- a/block/monitor/block-hmp-cmds.c
> +++ b/block/monitor/block-hmp-cmds.c
> @@ -760,7 +760,7 @@ void hmp_info_blockstats(MonitorHMP *hmp, const QDict *qdict)
>   
>   void hmp_info_block_jobs(MonitorHMP *hmp, const QDict *qdict)
>   {
> -    BlockJobInfoList *list;
> +    BlockJobInfoList *list, *info;
>   
>       list = qmp_query_block_jobs(&error_abort);
>   
> @@ -769,26 +769,25 @@ void hmp_info_block_jobs(MonitorHMP *hmp, const QDict *qdict)
>           return;
>       }
>   
> -    while (list) {
> -        if (list->value->type == JOB_TYPE_STREAM) {
> +    for (info = list; info; info = info->next) {
> +        if (info->value->type == JOB_TYPE_STREAM) {
>               monitor_hmp_printf(hmp, "Streaming device %s: Completed %" PRId64
>                                  " of %" PRId64 " bytes, speed limit %" PRId64
>                                  " bytes/s\n",
> -                               list->value->device,
> -                               list->value->offset,
> -                               list->value->len,
> -                               list->value->speed);
> +                               info->value->device,
> +                               info->value->offset,
> +                               info->value->len,
> +                               info->value->speed);
>           } else {
>               monitor_hmp_printf(hmp, "Type %s, device %s: Completed %" PRId64
>                                  " of %" PRId64 " bytes, speed limit %" PRId64
>                                  " bytes/s\n",
> -                               JobType_str(list->value->type),
> -                               list->value->device,
> -                               list->value->offset,
> -                               list->value->len,
> -                               list->value->speed);
> +                               JobType_str(info->value->type),
> +                               info->value->device,
> +                               info->value->offset,
> +                               info->value->len,
> +                               info->value->speed);
>           }
> -        list = list->next;
>       }
>   
>       qapi_free_BlockJobInfoList(list);

Friendly ping.
It has two Reviewed-by tags and has been
sitting on the list for three weeks now.
Is there anything else needed to get it into the tree?

Thanks,
zhuwei


