Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EA0606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=QoDQ4cb6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaniv-0002Zf-1b; Tue, 08 Dec 2026 00:26:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xaniq-0002ZV-Nw
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 00:26:41 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xanin-0003Cu-WD
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 00:26:40 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B85QRGt047647
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Tue, 8 Dec 2026 14:26:27 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=mmByy6FeM8xAP/h3AIFskKHrSBQ1QSAhflbixfOWEyY=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796707587; v=1;
 b=QoDQ4cb606yjIP761BDmFwhMf4bPwuUvQfNblFQkMrDI2u8CQwVaAi7KqaB6IdWU
 Cfhbu18GsVfok326E1ckpqLdLzwk0Zusw8gJFQC38NpU3IHL6I7UOKVobdx3RmhE
 mGjPsRGcVsPZhI03aLfgJKdhv38DSuZyirVfRkTvNZx7lprwZ3jH7bq6B0w8/KCA
 ZQd2ir12lUehHwsNsZYaP7obmH4zHYV64FzarbbyVulnBw7ttiP4fpscjRpQizMy
 Adl5hRu9zvDWKVmQ1U1INALHQ/N+F0tqiqAG/s8aR82y75mDlG9lIzUinJ19ySdW
 AWlZfdDa4D7/iyXwzM1lWg==
Message-ID: <278e4510-4720-4c74-89f6-13b14e44293d@rsg.ci.i.u-tokyo.ac.jp>
Date: Tue, 8 Dec 2026 14:26:26 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>
References: <20261119183939.3421111-1-peter.maydell@linaro.org>
 <8128c827-92c9-4da0-8dd1-dd51e509bc4e@oss.qualcomm.com>
 <CAFEAcA8wqNQfOMuTPRCQ3JBtKE4BHB=o6RTQFwO2b2i7Dw9b_A@mail.gmail.com>
 <1fc95e07-bbe6-4e3f-8c9b-1e6c7550f59b@oss.qualcomm.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <1fc95e07-bbe6-4e3f-8c9b-1e6c7550f59b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=49.212.243.89;
 envelope-from=odaki@rsg.ci.i.u-tokyo.ac.jp; helo=www3579.sakura.ne.jp
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/08 6:36, Philippe Mathieu-Daudé wrote:
> On 7/12/26 19:45, Peter Maydell wrote:
>> On Mon, 7 Dec 2026 at 17:41, Philippe Mathieu-Daudé
>> <philmd@oss.qualcomm.com> wrote:
>>>
>>> On 19/11/26 19:39, Peter Maydell wrote:
>>>> In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
>>>> error, we continue in the function to call net_fill_rstate() with a
>>>> negative size.  Before commit e9e0a5854b6dc, this was harmless, as
>>>> the loop in net_fill_rstate() would not execute, so it did nothing
>>>> and returned.  However, in that commit we added an assertion that
>>>> when the loop has finished it has completed handling of all the data
>>>> and the size is now zero.  That assert will fire if we get
>>>> EWOULDBLOCK and pass a negative size into net_fill_rstate().
>>>>
>>>> The code as it stands today has this flow of execution because
>>>> originally net_fill_rstate() was inline inside net_socket_send(), and
>>>> so it was perhaps a bit more obvious that it would do nothing for a
>>>> negative size value.  However, now it's out-of-line it's definitely
>>>> confusing to call it in the error case.  Return early instead.
>>>>
>>>> This fixes a bug where using -netdev socket for real world workloads
>>>> tends to cause QEMU to hit this assertion. This bug has been present
>>>> in the code for a decade, but recent changes to io_uring code in QEMU
>>>> in the 10.2 timeframe seem to have made it more likely to occur.
>>>>
>>>> The same problem also exists in net_stream_data_send(), though this
>>>> one hasn't been observed to cause problems in the wild.
>>>>
>>>> Thanks to Alistair Bayley for tracking down the cause of this bug and
>>>> suggesting the fix, and to Travis Frisinger for providing a
>>>> standalone test that triggers the assertion.
>>>>
>>>> Cc: qemu-stable@nongnu.org
>>>> Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in 
>>>> net_fill_rstate()")
>>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
>>>> Suggested-by: Alistair Bayley <https://gitlab.com/abayley>
>>>> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>>>> ---
>>>> These functions could usefully be simplified to remove the gotos,
>>>> but for this bugfix for stable and for 11.2 let's just do the
>>>> simple direct change.
>>>> ---
>>>>    net/socket.c      | 4 +++-
>>>>    net/stream_data.c | 1 +
>>>>    2 files changed, 4 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/net/socket.c b/net/socket.c
>>>> index 1ad03fc9d45..eb0fc4e404b 100644
>>>> --- a/net/socket.c
>>>> +++ b/net/socket.c
>>>> @@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
>>>>
>>>>        size = recv(s->fd, buf1, sizeof(buf1), 0);
>>>>        if (size < 0) {
>>>> -        if (errno != EWOULDBLOCK)
>>>> +        if (errno != EWOULDBLOCK) {
>>>>                goto eoc;
>>>> +        }
>>>> +        return;
>>>>        } else if (size == 0) {
>>>>            /* end of connection */
>>>>        eoc:
>>>> diff --git a/net/stream_data.c b/net/stream_data.c
>>>> index 73b45da9fe3..5dd766cb8cb 100644
>>>> --- a/net/stream_data.c
>>>> +++ b/net/stream_data.c
>>>> @@ -101,6 +101,7 @@ gboolean net_stream_data_send(QIOChannel *ioc, 
>>>> GIOCondition condition,
>>>
>>> Expanding context:
>>>
>>>   >       size = qio_channel_read(d->ioc, buf1, sizeof(buf1), NULL);
>>>   >       if (size < 0) {
>>>>            if (errno != EWOULDBLOCK) {
>>>
>>> qio_channel_read() docstring:
>>>
>>>    * Returns: the number of bytes read, or -1 on error,
>>>    * or QIO_CHANNEL_ERR_BLOCK if no data is available
>>>    * and the channel is non-blocking
>>>
>>> Shouldn't we check the QIOChannel result rather than errno?
>>>
>>>           if (size == QIO_CHANNEL_ERR_BLOCK) {
>>>               return G_SOURCE_CONTINUE;
>>>           }
>>>           if (size < 0) {
>>>               goto eoc;
>>>           } else if (size == 0) {
>>>               /* end of connection */
>>>           eoc:
>>
>> Looks like it -- mistake introduced in commit 1f9c890fa3b6a
>> ("net: stream: move to QIO to enable additional parameters")
>> which changed a recv() call to a qio_channel_read() call without
>> updating the error handling path. I think that's a separate bug
>> to this one, technically.
> 
> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> But I rather post a v2 with the separate change.

Checking only errno != EWOULDBLOCK is also problematic on Windows.

util/oslib-win32.c maps WSAEWOULDBLOCK to EAGAIN with a comment saying 
"not using EWOULDBLOCK as we don't want code to have to check both 
EWOULDBLOCK and EAGAIN".

Here and in net_socket_send(), however, we only check EWOULDBLOCK and 
ignore EAGAIN instead. That's not a regression from this patch either.

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

Regards,
Akihiko Odaki

