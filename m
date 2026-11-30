Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D9E606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OStFI+ql;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IPK6UhYs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CsSgjnQA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bic0pVQy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fkNLcPGeqsVoJ6wApkorz926jyGVAe72S1Y0rWdXodM=; b=OStFI+qlQHb2UuwBtUKBbVtEdg
	AnmpxHt7hNDgD1RAVv4oYHGSWnJyjTxEy1UZbrhL/nDn7b5wE7GUcJsq4FHlK4CsbvL+W3OZXbZVK
	fNFUz4c5VxarJ9UrIvVqT2tOTyPyLy7kQeiPgmbRxgtDJqz58/JqOzZeazIZwHACCO/g=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxfJ-000000004pq-2YFU;
	Mon, 30 Nov 2026 09:27:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxfI-000000004ph-0CIW
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:27:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/F7VnWXNFngd6VUb+w6OexDauerpjwcMZ88mX3rkdUA=; b=IPK6UhYshU2EfOkjaekXHrZb/Z
 I1YDaPNKyuS9OvYuARSXBolqqHbW84KxQ+z5DZa7uiUBmg1AMKumm/Uvp6cR3Q+uhG1TwE5X5Xq3f
 1jdd6+pmb6XS9074leujh75PQHAiX9gnE1LYCQSvHqPyTXbShaB8Pj5V+V8furFe8WXo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/F7VnWXNFngd6VUb+w6OexDauerpjwcMZ88mX3rkdUA=; b=CsSgjnQA8AeA5lIkDNW4R+eNBH
 NXeq/TDsd7H2WVDHX2jzpkSBD0DQ9TDoWu/nFZKHT5F+dKILMxhRc18K2EyRjYzcEMYskr0owKzGq
 xv8yOAkBTo2ns0/bkNSuH8Dlt0W3KIdQvXBembHd/C8o+29sPynwHTq6QmeWCq1z3YDs=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxfF-00000000704-1CvS for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:27:15 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso663630f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796030827; x=1796635627; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/F7VnWXNFngd6VUb+w6OexDauerpjwcMZ88mX3rkdUA=;
 b=bic0pVQylqUlBMtEN2jw4lNsanxnLWrXvmhe3INiY6owB9hJVUEW1vzXjeKazZr5JY
 hOKtp8CsFMpFx+pULBylyY6wXRk9QVgNFLfI4L6uSWu5HlVDXE43+65GTuCEDYn7fZYY
 bAR9j+frquRSduDwnP5wKUF8b3PBt3TQts/rqZs9D/zucg8CSUzfwEJhznQAma0Yv88O
 AcRtMV0ZWQBfMu/mXhOVCYz+N1zUmxl9G+yDfEz5Jiy1ol9/itWLxMaPz1AE1Mqf43Qs
 OMr4ggs9d8nejR1fcQ68M8mhKBdBr+WSQs0D5Vok+6k0SOlDgMNOx2cysczzglYqxaTj
 GCkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796030827; x=1796635627;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/F7VnWXNFngd6VUb+w6OexDauerpjwcMZ88mX3rkdUA=;
 b=miF366YDdIZszmWYrJpEUpgyg88d98V419Oj7RF3w5P3yCNjyIsqyFBQurcSjgt8fU
 OkVYBZmTp06p2xwUIw3O4enzdToU3+ZemTdF6VZbXAt1PtMVQ+ZsOgYsKrUkRtfycJug
 riumnfFd7r4PlWBM66wh2HbXDFTw0ccp5wN2RqoZaYfu9N59nA0rpr/9GG/JZs1VHgaw
 Hi84emqIDrxlJ6MrCLMNYZgenhjxYmp862peDmacXwO/uOZFc3X1TUbtGRRpdzm5VN0y
 XWEqPh2gSmyDEXAM8T+ioI6yN7UoqbsNy4lG1o73XSQVi4mNBWyC1Oi/DgOKSyzP6h6L
 iiyg==
X-Gm-Message-State: APuU4Z/T5WKtQlU9WP4o7i3KHtXD2iBqc805pdmb5XvzdC8y0h+GK4rY
 1eTSp81czENgETDvNTCmgiQZdIUFhtPUmbM0tSE9rXuyH341XsTMVsxJkJjsDLTEllxFvw6SedL
 FFblToKSMR9RXVlOC0SCiYEuC7MzlgSsi3eztzQLcvBcow3hlODqkV5EYlFik9Mh2+wjIHkmYgF
 D2ufD1Vg==
X-Gm-Gg: AZFdTZdhh99FAz/lYuETdPYJDEUNocm0tvi2bl6pxCTLmhbNr1CJrRMiyIPCf/xGAlk
 LwAQvWbdb7gAbplgEchPAK+GB7sce2MIl3oe50YXVlcOpxv6uJXaHk668k0EO3PwEjSSUxgYVEo
 nf3nav+I6Ph2VvINBlDBUpGz1nHHRB9TWmPPovLhjwXxqTNv1tE1ZHy/sz4Ufu/iCJSaqygGzcC
 D0n/ETs8D+5yPURAoITsucFf3QwS5IpU80FyM0cMCJBa1hxTpP67Rk+iBb3g4ZSs7+AtPQToeWu
 r3pMzUwT6fmARmVO1ZNfPXesbkwMZRJg7QXMtHm0U+1705a506gPKFe6Nz41d/NLOXMlKpR6MQC
 cOLhVFC9hEGWTju6UiaB6oHEbLVBFg7xTO5Q0uwJrFuvPicIFs/3QDoABtFvO5pqWWucNPnee/s
 9edRhu0jsC9qLTPGdLCnK/Oefm/152BcC/taWSVqsqFg3ykd+kU4ApgOMvwaT5DJPei9I441e7W
 7BHpEBbma/n2cGhzTO+8IzO19ju0pQfR8jKav0sMWF58hIbaAI2vAJMaI3ABkoCgxBCXXQ8z3we
 BLXwFUnOYoOTFe+VhEdcTJd9sVJthVyFLg8ezIfCpYpJJlQ3LUW0DnvV+bET3M6hy7qWpIXfz8j
 FkXM1z5otde6OU2N4Sjdida/q0TpPl1GBfTp08mkazRC2BZTs2VL2KuvnwDk5MW8JOTmv/GTlkO
 My8sYIOxYgdYlMCNY=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id
 ffacd0b85a97d-4afe519cf4fmr55843135f8f.34.1796030826483; 
 Mon, 30 Nov 2026 01:27:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f281sm60457248f8f.22.2026.11.30.01.27.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:27:06 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:27:04 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id795de7dfe1324fb00660b6f8a9043732aa3e84c
X-Gerrit-Change-Number: 2356
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2356?usp=email>
X-Gerrit-Commit: 5d44028e7b241ed169c882c9022c31e997143591
In-Reply-To: <gerrit.1795704131000.Id795de7dfe1324fb00660b6f8a9043732aa3e84c@gerrit.openvpn.net>
References: <gerrit.1795704131000.Id795de7dfe1324fb00660b6f8a9043732aa3e84c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzA0MTMxMDAwLklkNzk1ZGU3ZGZlMTMyNGZiMDA2NjBiNmY4YTkwNDM3MzJhYTNlODRjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <839b6dfbe2441c77669e24fb391fdb0b108470af-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXxfF-00000000704-1CvS
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: report
 pipe creation errors where they happen
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0268388864594959478=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0268388864594959478==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fnVWE20+4cw="; charset=UTF-8

--fnVWE20+4cw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Heiko Hun=
d, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Gert Doering, Heiko Hund, 
=

I'd like you to reexamine a change=2E Please visit

    https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2356?usp=3Demail

to look at the new patch set (#2=
)=2E

The following approvals got outdated and were removed:
Code-Review+2 =
by Heiko Hund

The change is no longer submittable: Code-Review and checks~=
ChecksSubmitRule are unsatisfied now=2E


Change subject: openvpnserv: repo=
rt pipe creation errors where they happen
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

openvpnserv: report pipe creation errors where=
 they happen

Log failures to create or disconnect the first pipe instance =
with
their own messages, instead of falling through to the generic one=2E
T=
his makes a pipe name already in use distinguishable, and logs
the error be=
fore CloseHandleEx() can clobber it=2E

Change-Id: Id795de7dfe1324fb00660b6=
f8a9043732aa3e84c
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
--=
-
M src/openvpnserv/interactive=2Ec
1 file changed, 18 insertions(+), 15 de=
letions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/56/2356/2

diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpns=
erv/interactive=2Ec
index 240aeaf=2E=2E05d0de8 100644
--- a/src/openvpnserv=
/interactive=2Ec
+++ b/src/openvpnserv/interactive=2Ec
@@ -4079,36 +4079,39=
 @@
     swprintf(pipe_name, _countof(pipe_name), L"\\\\=2E\\pipe\\" _L(PAC=
KAGE) L"%ls\\service",
              service_instance);
 
+    HANDLE pipe =
=3D INVALID_HANDLE_VALUE;
+    DWORD error =3D ERROR_SUCCESS;
+
     static=
 HANDLE blocker =3D INVALID_HANDLE_VALUE;
     if (blocker =3D=3D INVALID_H=
ANDLE_VALUE)
     {
         blocker =3D CreateNamedPipe(pipe_name, flags |=
 FILE_FLAG_FIRST_PIPE_INSTANCE, mode,
                                   PI=
PE_UNLIMITED_INSTANCES, 1024, 1024, 0, &sa);
-        if (blocker !=3D INVA=
LID_HANDLE_VALUE && !DisconnectNamedPipe(blocker))
+        if (blocker =3D=
=3D INVALID_HANDLE_VALUE)
         {
-            DWORD error =3D GetLastEr=
ror();
+            error =3D MsgToEventLog(M_SYSERR, L"Could not create fi=
rst instance of named pipe");
+            goto out;
+        }
+        if=
 (!DisconnectNamedPipe(blocker))
+        {
+            error =3D MsgToEve=
ntLog(M_SYSERR, L"Could not disconnect first instance of named pipe");
    =
         CloseHandleEx(&blocker);
-            SetLastError(error);
+      =
      goto out;
         }
     }
 
-    /* Without the first instance, fai=
l and try again with the next call */
-    HANDLE pipe =3D INVALID_HANDLE_V=
ALUE;
-    if (blocker !=3D INVALID_HANDLE_VALUE)
-    {
-        pipe =3D =
CreateNamedPipe(pipe_name, flags, mode, PIPE_UNLIMITED_INSTANCES, 1024, 102=
4, 0,
-                               &sa);
-    }
-
+    pipe =3D CreateNa=
medPipe(pipe_name, flags, mode, PIPE_UNLIMITED_INSTANCES, 1024, 1024, 0, &s=
a);
     if (pipe =3D=3D INVALID_HANDLE_VALUE)
     {
-        DWORD error =
=3D MsgToEventLog(M_SYSERR, L"Could not create named pipe");
-        Local=
Free(sd);
-        SetLastError(error);
-        return INVALID_HANDLE_VALU=
E;
+        error =3D MsgToEventLog(M_SYSERR, L"Could not create named pipe=
");
     }
 
+out:
     LocalFree(sd);
+    if (pipe =3D=3D INVALID_HANDLE_=
VALUE)
+    {
+        SetLastError(error);
+    }
     return pipe;
 }
 

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2356?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id795de7dfe1324=
fb00660b6f8a9043732aa3e84c
Gerrit-Change-Number: 2356
Gerrit-PatchSet: 2
Ge=
rrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Heiko Hund <heiko@ist=2Eeigentlich=
=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Attentio=
n: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@green=
ie=2Emuc=2Ede>

--fnVWE20+4cw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Heiko Hund, R=C4=83zvan C=
ojocaru=2E </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #2</stro=
ng> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2356?usp=3Demail">View Change</a></p><p>The following approvals got =
outdated and were removed:
Code-Review+2 by Heiko Hund</p><p>The change is =
no longer submittable: Code-Review and checks~ChecksSubmitRule are unsatisf=
ied now=2E</p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">openvpnserv: report pipe creation errors where =
they happen<br><br>Log failures to create or disconnect the first pipe inst=
ance with<br>their own messages, instead of falling through to the generic =
one=2E<br>This makes a pipe name already in use distinguishable, and logs<b=
r>the error before CloseHandleEx() can clobber it=2E<br><br>Change-Id: Id79=
5de7dfe1324fb00660b6f8a9043732aa3e84c<br>Signed-off-by: Razvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpnserv/interactive=2Ec<br>1=
 file changed, 18 insertions(+), 15 deletions(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/56/2356/2=
</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap=
;"><span>diff --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/int=
eractive=2Ec</span><br><span>index 240aeaf=2E=2E05d0de8 100644</span><br><s=
pan>--- a/src/openvpnserv/interactive=2Ec</span><br><span>+++ b/src/openvpn=
serv/interactive=2Ec</span><br><span>@@ -4079,36 +4079,39 @@</span><br><spa=
n>     swprintf(pipe_name, _countof(pipe_name), L&quot;\\\\=2E\\pipe\\&quot=
; _L(PACKAGE) L&quot;%ls\\service&quot;,</span><br><span>              serv=
ice_instance);</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    HANDLE pipe =3D INVALID_HANDLE_VALUE;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    DWORD error =3D ERROR_SUCCESS;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     sta=
tic HANDLE blocker =3D INVALID_HANDLE_VALUE;</span><br><span>     if (block=
er =3D=3D INVALID_HANDLE_VALUE)</span><br><span>     {</span><br><span>    =
     blocker =3D CreateNamedPipe(pipe_name, flags | FILE_FLAG_FIRST_PIPE_IN=
STANCE, mode,</span><br><span>                                   PIPE_UNLIM=
ITED_INSTANCES, 1024, 1024, 0, &amp;sa);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        if (blocker !=3D INVALID_HANDLE_VALUE &amp;&amp;=
 !DisconnectNamedPipe(blocker))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        if (blocker =3D=3D INVALID_HANDLE_VALUE)</span><br><spa=
n>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   DWORD error =3D GetLastError();</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            error =3D MsgToEventLog(M_SYSERR, L&quot;Could n=
ot create first instance of named pipe&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            goto out;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (!DisconnectNamedPipe(blocker))</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            error =3D MsgToEventLog(M_SYS=
ERR, L&quot;Could not disconnect first instance of named pipe&quot;);</span=
><br><span>             CloseHandleEx(&amp;blocker);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            SetLastError(error);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            goto out;</span><b=
r><span>         }</span><br><span>     }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    /* Without the first instance, fa=
il and try again with the next call */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    HANDLE pipe =3D INVALID_HANDLE_VALUE;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    if (blocker !=3D INVALID_HANDLE_VA=
LUE)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-        pipe =3D CreateNamedPipe(=
pipe_name, flags, mode, PIPE_UNLIMITED_INSTANCES, 1024, 1024, 0,</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                               &=
amp;sa);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    pipe =3D CreateNamedPipe(pipe_name, flags, m=
ode, PIPE_UNLIMITED_INSTANCES, 1024, 1024, 0, &amp;sa);</span><br><span>   =
  if (pipe =3D=3D INVALID_HANDLE_VALUE)</span><br><span>     {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        DWORD error =3D MsgToEvent=
Log(M_SYSERR, L&quot;Could not create named pipe&quot;);</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        LocalFree(sd);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        SetLastError(error);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        return INVALID_HANDLE_VA=
LUE;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        error =
=3D MsgToEventLog(M_SYSERR, L&quot;Could not create named pipe&quot;);</spa=
n><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+out:</span><br><span>     LocalFree(sd);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    if (pipe =3D=3D INVALID_HANDLE_VA=
LUE)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        SetLastError(error);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n>     return pipe;</span><br><span> }</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2356?usp=3Demail">chang=
e 2356</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2356?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Id795de7dfe1324fb00660b6f8a9043732aa3e84c </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2356 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Heiko=
 Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Heiko Hund &lt;heik=
o@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Att=
ention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--fnVWE20+4cw=--


--===============0268388864594959478==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0268388864594959478==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0268388864594959478==--

